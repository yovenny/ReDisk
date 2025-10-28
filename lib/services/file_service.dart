import 'dart:io';
import 'package:process_run/shell.dart';
import '../models/directory_item.dart';

class FileService {
  final Shell _shell = Shell();

  /// Get all directories in user's home directory
  Future<List<DirectoryItem>> getUserDirectories() async {
    // Get the real user home directory, not the sandboxed one
    String homeDir = Platform.environment['HOME'] ?? '';
    
    // If we're in a sandbox container, get the real home directory
    if (homeDir.contains('Library/Containers')) {
      // Extract username and construct real home path
      final username = homeDir.split('/')[2]; // /Users/username/...
      homeDir = '/Users/$username';
      print('⚠️  Detected sandbox, using real home: $homeDir');
    }
    
    print('🏠 Home directory: $homeDir'); // Debug
    
    if (homeDir.isEmpty) {
      throw Exception('Could not determine home directory');
    }

    final List<DirectoryItem> items = [];

    try {
      final homeDirectory = Directory(homeDir);
      
      // Scan all entries in home directory
      await for (final entity in homeDirectory.list(followLinks: false)) {
        try {
          final name = entity.path.split('/').last;
          
          // Skip certain system directories that shouldn't be migrated
          if (_shouldSkipDirectory(name)) {
            continue;
          }
          
          // Check if it's a symlink first (before checking if it's a directory)
          final isSymlink = await FileSystemEntity.isLink(entity.path);
          String? symlinkTarget;
          
          if (isSymlink) {
            try {
              final link = Link(entity.path);
              symlinkTarget = await link.target();
              print('🔗 Found symlink: $name -> $symlinkTarget');
            } catch (e) {
              print('⚠️ Could not read symlink target for $name: $e');
            }
            
            // Add symlink to list
            items.add(DirectoryItem(
              name: name,
              path: entity.path,
              size: 0,
              isSymlink: true,
              symlinkTarget: symlinkTarget,
            ));
          } else if (entity is Directory) {
            // It's a real directory
            print('📁 Found directory: $name');
            
            // Get directory size
            final size = await _getDirectorySize(entity.path);
            if (size > 0) {
              print('📊 Size of $name: $size bytes');
            }

            items.add(DirectoryItem(
              name: name,
              path: entity.path,
              size: size,
              isSymlink: false,
              symlinkTarget: null,
            ));
          }
        } catch (e) {
          print('⚠️ Error processing ${entity.path}: $e');
          // Continue with next item
        }
      }
      
      // Sort: non-symlinks first, then alphabetically by name
      items.sort((a, b) {
        if (a.isSymlink != b.isSymlink) {
          return a.isSymlink ? 1 : -1; // Non-symlinks first
        }
        // Alphabetically (case-insensitive)
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });

    } catch (e) {
      print('❌ Error scanning home directory: $e');
      rethrow;
    }

    print('📋 Total directories found: ${items.length}'); // Debug
    print('🔗 Symlinks found: ${items.where((i) => i.isSymlink).length}');
    return items;
  }

  /// Determine if a directory should be skipped
  bool _shouldSkipDirectory(String name) {
    // Skip system and application directories that shouldn't be migrated
    final skipList = [
      'Desktop',
      'Documents',
      'Downloads',
      'Movies',
      'Music',
      'Pictures',
      'Public',
      'Applications',
      '.Trash',
      '.localized',
    ];
    
    return skipList.contains(name);
  }

  /// Calculate directory size (approximate, for large directories)
  Future<int> _getDirectorySize(String path) async {
    try {
      // Use du command for efficiency
      final result = await _shell.run('du -sk "$path"');
      if (result.isNotEmpty && result.first.stdout != null) {
        final output = result.first.stdout.toString();
        final sizeInKB = int.tryParse(output.split('\t').first) ?? 0;
        return sizeInKB * 1024; // Convert to bytes
      }
    } catch (e) {
      // Fallback to manual calculation for small directories
      try {
        int totalSize = 0;
        await for (final entity in Directory(path).list(recursive: true)) {
          if (entity is File) {
            try {
              totalSize += await entity.length();
            } catch (e) {
              // Skip files we can't read
            }
          }
        }
        return totalSize;
      } catch (e) {
        // Return 0 if we can't calculate
        return 0;
      }
    }
    return 0;
  }

  /// Stop processes that might be using the directory
  Future<void> stopProcesses(String directoryName) async {
    try {
      // Stop gradle daemon if migrating .gradle
      if (directoryName.contains('gradle')) {
        await _shell.run('pkill -f gradle').catchError((e) => <ProcessResult>[]);
      }
      // Add more process stopping logic as needed
      await Future.delayed(const Duration(seconds: 1));
    } catch (e) {
      // Ignore errors - processes might not be running
    }
  }

  /// Move directory to target location
  Future<void> moveDirectory(
    String sourcePath,
    String targetPath,
    Function(double) onProgress,
  ) async {
    final sourceDir = Directory(sourcePath);
    final targetDir = Directory(targetPath);

    // Check if source exists
    if (!await sourceDir.exists()) {
      throw Exception('Source directory does not exist: $sourcePath');
    }

    // Create parent directory if needed
    final targetParent = targetDir.parent;
    if (!await targetParent.exists()) {
      await targetParent.create(recursive: true);
    }

    // Check if target already exists
    if (await targetDir.exists()) {
      throw Exception('Target directory already exists: $targetPath');
    }

    // Use mv command for efficiency
    try {
      await _shell.run('mv "$sourcePath" "$targetPath"');
      onProgress(1.0);
    } catch (e) {
      throw Exception('Failed to move directory: $e');
    }
  }

  /// Create symbolic link
  Future<void> createSymlink(String targetPath, String linkPath) async {
    final link = Link(linkPath);

    // Check if link path already exists
    if (await link.exists() ||
        await File(linkPath).exists() ||
        await Directory(linkPath).exists()) {
      throw Exception('Link path already exists: $linkPath');
    }

    try {
      await link.create(targetPath);
    } catch (e) {
      throw Exception('Failed to create symbolic link: $e');
    }
  }

  /// Verify symbolic link
  Future<bool> verifySymlink(String linkPath, String expectedTarget) async {
    try {
      final link = Link(linkPath);
      if (!await link.exists()) return false;

      final target = await link.target();
      return target == expectedTarget;
    } catch (e) {
      return false;
    }
  }

  /// Migrate a single directory
  Future<void> migrateDirectory(
    DirectoryItem item,
    String targetDiskPath,
    Function(MigrationProgress) onProgress,
  ) async {
    try {
      // Update status: moving
      onProgress(MigrationProgress(
        directory: item,
        status: MigrationStatus.moving,
        progress: 0.0,
      ));

      // Stop related processes
      await stopProcesses(item.name);

      // Calculate target path
      final targetPath = '$targetDiskPath/${item.name}';

      // Move directory
      await moveDirectory(
        item.path,
        targetPath,
        (progress) {
          onProgress(MigrationProgress(
            directory: item,
            status: MigrationStatus.moving,
            progress: progress * 0.8, // 80% for moving
          ));
        },
      );

      // Update status: creating symlink
      onProgress(MigrationProgress(
        directory: item,
        status: MigrationStatus.creatingSymlink,
        progress: 0.8,
      ));

      // Create symbolic link
      await createSymlink(targetPath, item.path);

      // Verify
      final verified = await verifySymlink(item.path, targetPath);
      if (!verified) {
        throw Exception('Symbolic link verification failed');
      }

      // Update status: completed
      onProgress(MigrationProgress(
        directory: item,
        status: MigrationStatus.completed,
        progress: 1.0,
      ));
    } catch (e) {
      onProgress(MigrationProgress(
        directory: item,
        status: MigrationStatus.failed,
        progress: 0.0,
        error: e.toString(),
      ));
    }
  }
}


