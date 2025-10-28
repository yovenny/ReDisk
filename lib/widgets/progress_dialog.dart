import 'package:flutter/material.dart';
import '../models/directory_item.dart';
import '../services/file_service.dart';

class ProgressDialog extends StatefulWidget {
  final List<DirectoryItem> directories;
  final String targetDiskPath;
  final FileService fileService;

  const ProgressDialog({
    super.key,
    required this.directories,
    required this.targetDiskPath,
    required this.fileService,
  });

  @override
  State<ProgressDialog> createState() => _ProgressDialogState();
}

class _ProgressDialogState extends State<ProgressDialog> {
  final Map<String, MigrationProgress> _progressMap = {};
  bool _isCompleted = false;
  int _successCount = 0;
  int _failedCount = 0;

  @override
  void initState() {
    super.initState();
    _initializeProgress();
    _startMigration();
  }

  void _initializeProgress() {
    for (final dir in widget.directories) {
      _progressMap[dir.path] = MigrationProgress(
        directory: dir,
        status: MigrationStatus.pending,
      );
    }
  }

  Future<void> _startMigration() async {
    for (final directory in widget.directories) {
      if (!mounted) break;

      await widget.fileService.migrateDirectory(
        directory,
        widget.targetDiskPath,
        (progress) {
          if (!mounted) return;
          setState(() {
            _progressMap[directory.path] = progress;

            if (progress.status == MigrationStatus.completed) {
              _successCount++;
            } else if (progress.status == MigrationStatus.failed) {
              _failedCount++;
            }
          });
        },
      );
    }

    if (mounted) {
      setState(() {
        _isCompleted = true;
      });
    }
  }

  double get _overallProgress {
    if (_progressMap.isEmpty) return 0.0;
    final total = _progressMap.values.fold<double>(
      0.0,
      (sum, item) => sum + item.progress,
    );
    return total / _progressMap.length;
  }

  Color _getStatusColor(MigrationStatus status, ColorScheme colorScheme) {
    switch (status) {
      case MigrationStatus.pending:
        return colorScheme.onSurfaceVariant.withOpacity(0.5);
      case MigrationStatus.moving:
      case MigrationStatus.creatingSymlink:
        return Colors.blue;
      case MigrationStatus.completed:
        return Colors.green;
      case MigrationStatus.failed:
        return Colors.red;
    }
  }

  IconData _getStatusIcon(MigrationStatus status) {
    switch (status) {
      case MigrationStatus.pending:
        return Icons.hourglass_empty;
      case MigrationStatus.moving:
        return Icons.drive_file_move;
      case MigrationStatus.creatingSymlink:
        return Icons.link;
      case MigrationStatus.completed:
        return Icons.check_circle;
      case MigrationStatus.failed:
        return Icons.error;
    }
  }

  String _getStatusText(MigrationStatus status) {
    switch (status) {
      case MigrationStatus.pending:
        return 'Waiting...';
      case MigrationStatus.moving:
        return 'Moving directory...';
      case MigrationStatus.creatingSymlink:
        return 'Creating symlink...';
      case MigrationStatus.completed:
        return 'Completed';
      case MigrationStatus.failed:
        return 'Failed';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Dialog(
      child: Container(
        width: 600,
        height: 500,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  _isCompleted ? Icons.done_all : Icons.sync,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  _isCompleted ? 'Migration Completed' : 'Migration in Progress',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Overall progress
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surfaceVariant.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Overall Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${(_overallProgress * 100).toStringAsFixed(0)}%',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _overallProgress,
                      minHeight: 8,
                      backgroundColor: colorScheme.surfaceVariant,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        colorScheme.primary,
                      ),
                    ),
                  ),
                  if (_isCompleted) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '$_successCount succeeded',
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (_failedCount > 0) ...[
                          const SizedBox(width: 16),
                          Icon(Icons.error, color: Colors.red, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            '$_failedCount failed',
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Individual progress
            Text(
              'Directory Progress',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                itemCount: _progressMap.length,
                itemBuilder: (context, index) {
                  final progress = _progressMap.values.elementAt(index);
                  final statusColor = _getStatusColor(progress.status, colorScheme);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _getStatusIcon(progress.status),
                                color: statusColor,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  progress.directory.name,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Text(
                                '${(progress.progress * 100).toStringAsFixed(0)}%',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: statusColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: progress.progress,
                              minHeight: 4,
                              backgroundColor: colorScheme.surfaceVariant,
                              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            progress.error ?? _getStatusText(progress.status),
                            style: TextStyle(
                              fontSize: 11,
                              color: progress.error != null
                                  ? Colors.red
                                  : colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (_isCompleted)
                  FilledButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.done),
                    label: const Text('Close'),
                  )
                else
                  TextButton(
                    onPressed: null,
                    child: const Text('Please wait...'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


