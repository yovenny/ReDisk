class DirectoryItem {
  final String name;
  final String path;
  final int size; // in bytes
  final bool isSymlink;
  final String? symlinkTarget;

  DirectoryItem({
    required this.name,
    required this.path,
    required this.size,
    required this.isSymlink,
    this.symlinkTarget,
  });

  String get sizeFormatted {
    if (size < 1024) return '$size B';
    if (size < 1024 * 1024) return '${(size / 1024).toStringAsFixed(1)} KB';
    if (size < 1024 * 1024 * 1024) {
      return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(size / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DirectoryItem &&
          runtimeType == other.runtimeType &&
          path == other.path;

  @override
  int get hashCode => path.hashCode;
}

enum MigrationStatus {
  pending,
  moving,
  creatingSymlink,
  completed,
  failed,
}

class MigrationProgress {
  final DirectoryItem directory;
  final MigrationStatus status;
  final double progress; // 0.0 to 1.0
  final String? error;

  MigrationProgress({
    required this.directory,
    required this.status,
    this.progress = 0.0,
    this.error,
  });

  MigrationProgress copyWith({
    MigrationStatus? status,
    double? progress,
    String? error,
  }) {
    return MigrationProgress(
      directory: directory,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      error: error ?? this.error,
    );
  }
}


