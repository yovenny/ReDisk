import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/directory_item.dart';
import '../services/file_service.dart';
import '../widgets/directory_list_panel.dart';
import '../widgets/selected_directories_panel.dart';
import '../widgets/progress_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FileService _fileService = FileService();
  List<DirectoryItem> _sourceDirectories = [];
  List<DirectoryItem> _selectedDirectories = [];
  String? _targetDiskPath;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSourceDirectories();
  }

  Future<void> _loadSourceDirectories() async {
    setState(() => _isLoading = true);
    try {
      print('🔄 Loading directories...');
      final directories = await _fileService.getUserDirectories();
      print('📋 Loaded ${directories.length} directories');
      setState(() {
        _sourceDirectories = directories;
        _isLoading = false;
      });
      
      // Show a snackbar if no directories found
      if (mounted && directories.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'No directories found. Check file access permissions in System Settings.',
            ),
            duration: const Duration(seconds: 5),
            action: SnackBarAction(
              label: 'Retry',
              onPressed: _loadSourceDirectories,
            ),
          ),
        );
      }
    } catch (e) {
      print('❌ Error loading directories: $e');
      setState(() => _isLoading = false);
      if (mounted) {
        _showErrorDialog('Failed to load directories: $e\n\nPlease check file access permissions.');
      }
    }
  }

  void _toggleDirectory(DirectoryItem item) {
    setState(() {
      if (_selectedDirectories.contains(item)) {
        _selectedDirectories.remove(item);
      } else {
        _selectedDirectories.add(item);
      }
    });
  }

  Future<void> _selectTargetDisk() async {
    String? selectedDirectory = await FilePicker.platform.getDirectoryPath(
      dialogTitle: 'Select Target Disk',
      lockParentWindow: true,
    );

    if (selectedDirectory != null) {
      setState(() {
        _targetDiskPath = selectedDirectory;
      });
    }
  }

  Future<void> _startMigration() async {
    if (_selectedDirectories.isEmpty) {
      _showErrorDialog('Please select at least one directory to migrate.');
      return;
    }

    if (_targetDiskPath == null || _targetDiskPath!.isEmpty) {
      _showErrorDialog('Please select a target disk location.');
      return;
    }

    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog();
    if (!confirmed) return;

    if (!mounted) return;

    // Show progress dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ProgressDialog(
        directories: _selectedDirectories,
        targetDiskPath: _targetDiskPath!,
        fileService: _fileService,
      ),
    );
  }

  Future<bool> _showConfirmationDialog() async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Migration'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('You are about to migrate ${_selectedDirectories.length} director(ies) to:'),
            const SizedBox(height: 8),
            Text(
              _targetDiskPath!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'This will:\n'
              '1. Move directories to the external disk\n'
              '2. Create symbolic links at original locations\n'
              '3. Require the disk to be mounted for access',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            const Text(
              '⚠️ Make sure to backup important data first!',
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Start Migration'),
          ),
        ],
      ),
    ) ?? false;
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('ReDisk - Directory Migration Tool'),
        elevation: 0,
        actions: [
          // Refresh button
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadSourceDirectories,
            tooltip: 'Refresh directory list',
          ),
          const SizedBox(width: 8),
          // Target disk selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.storage,
                    size: 20,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _targetDiskPath ?? 'Select Target Disk',
                    style: TextStyle(
                      fontSize: 13,
                      color: _targetDiskPath != null
                          ? theme.colorScheme.onSurfaceVariant
                          : theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.folder_open, size: 18),
                    onPressed: _selectTargetDisk,
                    tooltip: 'Browse',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Row(
              children: [
                // Left panel - Source directories
                Expanded(
                  flex: 3,
                  child: DirectoryListPanel(
                    directories: _sourceDirectories,
                    selectedDirectories: _selectedDirectories,
                    onToggle: _toggleDirectory,
                  ),
                ),
                
                // Divider
                Container(
                  width: 1,
                  color: theme.colorScheme.outlineVariant,
                ),
                
                // Right panel - Selected directories
                Expanded(
                  flex: 2,
                  child: SelectedDirectoriesPanel(
                    selectedDirectories: _selectedDirectories,
                    onRemove: _toggleDirectory,
                  ),
                ),
              ],
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: theme.colorScheme.outlineVariant,
              width: 1,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${_selectedDirectories.length} director(ies) selected',
              style: theme.textTheme.bodyMedium,
            ),
            FilledButton.icon(
              onPressed: _selectedDirectories.isEmpty || _targetDiskPath == null
                  ? null
                  : _startMigration,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start Migration'),
            ),
          ],
        ),
      ),
    );
  }
}


