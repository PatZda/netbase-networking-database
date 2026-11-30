import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:googleapis/drive/v3.dart' as drive;

import 'google_signin_service.dart';

class GoogleDriveService {
  static final GoogleDriveService _instance = GoogleDriveService._internal();
  factory GoogleDriveService() => _instance;
  GoogleDriveService._internal();

  final GoogleSignInService _authService = GoogleSignInService();
  static const String _backupFileName = 'netbase_backup.xlsx';
  static const String _xlsxMimeType =
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

  // Retry configuration
  static const int _maxRetries = 3;
  static const Duration _baseDelay = Duration(seconds: 1);
  static const Duration _maxDelay = Duration(seconds: 30);
  static const Duration _networkTimeout = Duration(seconds: 60);

  /// Upload XLSX backup to Google Drive with retry logic
  Future<BackupResult> uploadBackup({
    required List<int> content,
    required Map<String, dynamic> metadata,
  }) async {
    return await _retryOperation(() async {
      try {
        // Check network connectivity
        await _checkNetworkConnectivity();

        final driveApi = await _authService.getDriveApi();
        if (driveApi == null) {
          throw GoogleDriveException('Failed to get Drive API client');
        }

        final timestamp = DateTime.now().toIso8601String();
        final existingBackup = await _findPrimaryBackupFile(driveApi);

        final fileMetadata = drive.File()
          ..name = existingBackup?.name ?? _backupFileName
          ..mimeType = _xlsxMimeType
          ..description = 'NetBase editable XLSX backup'
          ..properties = {
            'app_version': metadata['app_version'] ?? '1.0.0',
            'device_info': metadata['device_info'] ?? 'Unknown',
            'contact_count': metadata['contact_count']?.toString() ?? '0',
            'backup_timestamp': timestamp,
            'backup_type': 'xlsx',
          };

        // Create media
        final media = drive.Media(
          Stream.fromIterable([content]),
          content.length,
          contentType: _xlsxMimeType,
        );

        final uploadedFile = existingBackup == null
            ? await driveApi.files
                .create(
                  fileMetadata,
                  uploadMedia: media,
                  $fields: 'id,name,size,createdTime,modifiedTime,properties',
                )
                .timeout(_networkTimeout)
            : await driveApi.files
                .update(
                  fileMetadata,
                  existingBackup.id,
                  uploadMedia: media,
                  $fields: 'id,name,size,createdTime,modifiedTime,properties',
                )
                .timeout(_networkTimeout);

        final uploadedFileId = uploadedFile.id;
        if (uploadedFileId == null || uploadedFileId.isEmpty) {
          throw GoogleDriveException(
              'Google Drive did not return uploaded file ID');
        }

        final verifiedFile = await _verifyUploadedBackup(
          driveApi,
          uploadedFileId,
        );

        return BackupResult(
          success: true,
          fileId: uploadedFileId,
          fileName: verifiedFile.name ?? uploadedFile.name ?? fileMetadata.name,
          uploadTime: verifiedFile.modifiedTime ??
              uploadedFile.modifiedTime ??
              DateTime.now(),
          fileSize: content.length,
        );
      } catch (error) {
        throw _handleError(error, 'Upload');
      }
    }, 'uploadBackup');
  }

  /// Download backup from Google Drive with retry logic
  Future<DownloadResult> downloadBackup(String fileId) async {
    return await _retryOperation(() async {
      try {
        // Check network connectivity
        await _checkNetworkConnectivity();

        final driveApi = await _authService.getDriveApi();
        if (driveApi == null) {
          throw GoogleDriveException('Failed to get Drive API client');
        }

        // Get file metadata with timeout
        final file = await driveApi.files
            .get(
              fileId,
              $fields: 'id,name,size,createdTime,properties',
            )
            .timeout(_networkTimeout) as drive.File;

        // Download file content with timeout
        final media = await driveApi.files
            .get(
              fileId,
              downloadOptions: drive.DownloadOptions.fullMedia,
            )
            .timeout(_networkTimeout) as drive.Media;

        final List<int> dataStore = [];
        await for (final data in media.stream) {
          dataStore.addAll(data);
        }

        return DownloadResult(
          success: true,
          contentBytes: dataStore,
          fileName: file.name ?? 'backup.xlsx',
          fileSize: int.tryParse(file.size ?? '0') ?? dataStore.length,
          createdTime: file.createdTime,
          metadata: _stringProperties(file.properties),
        );
      } catch (error) {
        throw _handleError(error, 'Download');
      }
    }, 'downloadBackup');
  }

  /// List all backup files
  Future<List<BackupFileInfo>> listBackups() async {
    try {
      final driveApi = await _authService.getDriveApi();
      if (driveApi == null) {
        throw GoogleDriveException('Failed to get Drive API client');
      }

      final fileList = await _listXlsxFiles(driveApi);

      return _toBackupFileInfoList(fileList.files ?? []);
    } catch (error) {
      debugPrint('Error listing backups: $error');
      throw GoogleDriveException('Failed to list backups: $error');
    }
  }

  /// Find the preferred XLSX backup file in Google Drive.
  Future<BackupFileInfo?> findLatestBackup() async {
    try {
      final driveApi = await _authService.getDriveApi();
      if (driveApi == null) {
        throw GoogleDriveException('Failed to get Drive API client');
      }

      final primaryBackup = await _findPrimaryBackupFile(driveApi);
      if (primaryBackup != null) return primaryBackup;

      final fileList = await _listXlsxFiles(driveApi, pageSize: 1);
      final files = _toBackupFileInfoList(fileList.files ?? []);
      return files.isNotEmpty ? files.first : null;
    } catch (error) {
      debugPrint('Error finding latest backup: $error');
      throw GoogleDriveException('Failed to find backup: $error');
    }
  }

  Future<drive.FileList> _listXlsxFiles(
    drive.DriveApi driveApi, {
    int? pageSize,
  }) {
    return driveApi.files
        .list(
          q: "trashed=false and name contains '.xlsx'",
          orderBy: 'modifiedTime desc',
          pageSize: pageSize,
          $fields:
              'files(id,name,size,createdTime,modifiedTime,properties,mimeType)',
        )
        .timeout(_networkTimeout);
  }

  List<BackupFileInfo> _toBackupFileInfoList(List<drive.File> files) {
    final backups = <BackupFileInfo>[];
    for (final file in files) {
      final name = file.name;
      final id = file.id;
      if (id == null || name == null || !name.toLowerCase().endsWith('.xlsx')) {
        continue;
      }
      backups.add(BackupFileInfo(
        id: id,
        name: name,
        size: int.tryParse(file.size ?? '0') ?? 0,
        createdTime: file.createdTime,
        modifiedTime: file.modifiedTime,
        properties: _stringProperties(file.properties),
      ));
    }
    return backups;
  }

  Map<String, String> _stringProperties(Map<String, String?>? properties) {
    if (properties == null) return {};
    return properties.map((key, value) => MapEntry(key, value ?? ''));
  }

  Future<BackupFileInfo?> _findPrimaryBackupFile(
    drive.DriveApi driveApi,
  ) async {
    final exactMatch = await driveApi.files
        .list(
          q: "trashed=false and name='$_backupFileName'",
          orderBy: 'modifiedTime desc',
          pageSize: 1,
          $fields:
              'files(id,name,size,createdTime,modifiedTime,properties,mimeType)',
        )
        .timeout(_networkTimeout);

    final exactFiles = _toBackupFileInfoList(exactMatch.files ?? []);
    return exactFiles.isNotEmpty ? exactFiles.first : null;
  }

  Future<drive.File> _verifyUploadedBackup(
    drive.DriveApi driveApi,
    String fileId,
  ) async {
    final file = await driveApi.files
        .get(
          fileId,
          $fields: 'id,name,size,modifiedTime',
        )
        .timeout(_networkTimeout) as drive.File;

    if (file.id == null || file.name == null) {
      throw GoogleDriveException('Uploaded file could not be verified');
    }

    return file;
  }

  /// Read the raw XLSX bytes from the newest editable backup on Google Drive.
  Future<DownloadResult> downloadLatestBackup() async {
    final latestBackup = await findLatestBackup();
    if (latestBackup == null) {
      throw GoogleDriveException(
        'No XLSX backup found on Google Drive',
      );
    }
    return downloadBackup(latestBackup.id);
  }

  /// Delete backup file
  Future<bool> deleteBackup(String fileId) async {
    try {
      final driveApi = await _authService.getDriveApi();
      if (driveApi == null) {
        throw GoogleDriveException('Failed to get Drive API client');
      }

      await driveApi.files.delete(fileId);
      return true;
    } catch (error) {
      debugPrint('Error deleting backup: $error');
      return false;
    }
  }

  /// Get storage usage information
  Future<StorageInfo> getStorageInfo() async {
    return await _retryOperation(() async {
      try {
        await _checkNetworkConnectivity();

        final driveApi = await _authService.getDriveApi();
        if (driveApi == null) {
          throw GoogleDriveException('Failed to get Drive API client');
        }

        final about = await driveApi.about
            .get($fields: 'storageQuota,user')
            .timeout(_networkTimeout);
        final quota = about.storageQuota;

        return StorageInfo(
          totalBytes: int.tryParse(quota?.limit ?? '0') ?? 0,
          usedBytes: int.tryParse(quota?.usage ?? '0') ?? 0,
          userEmail: about.user?.emailAddress ?? 'Unknown',
        );
      } catch (error) {
        throw _handleError(error, 'Get storage info');
      }
    }, 'getStorageInfo');
  }

  /// Retry operation with exponential backoff
  Future<T> _retryOperation<T>(
    Future<T> Function() operation,
    String operationName,
  ) async {
    int attempt = 0;
    Duration delay = _baseDelay;

    while (attempt < _maxRetries) {
      try {
        return await operation();
      } catch (error) {
        attempt++;

        if (attempt >= _maxRetries || !_isRetryableError(error)) {
          debugPrint('$operationName failed after $attempt attempts: $error');
          rethrow;
        }

        debugPrint(
            '$operationName attempt $attempt failed: $error. Retrying in ${delay.inSeconds}s...');
        await Future.delayed(delay);

        // Exponential backoff with jitter
        delay = Duration(
          milliseconds: (delay.inMilliseconds * 2).clamp(
            _baseDelay.inMilliseconds,
            _maxDelay.inMilliseconds,
          ),
        );
      }
    }

    throw GoogleDriveException(
        '$operationName failed after $_maxRetries attempts');
  }

  /// Check if error is retryable
  bool _isRetryableError(dynamic error) {
    if (error is SocketException) return true;
    if (error is TimeoutException) return true;
    if (error is HttpException) {
      // Retry on server errors (5xx) and some client errors
      final statusCode = error.message.contains('500') ||
          error.message.contains('502') ||
          error.message.contains('503') ||
          error.message.contains('504') ||
          error.message.contains('429'); // Rate limit
      return statusCode;
    }
    if (error.toString().contains('network') ||
        error.toString().contains('connection') ||
        error.toString().contains('timeout')) {
      return true;
    }
    return false;
  }

  /// Check network connectivity
  Future<void> _checkNetworkConnectivity() async {
    try {
      final result = await InternetAddress.lookup('www.googleapis.com')
          .timeout(const Duration(seconds: 10));
      if (result.isEmpty || result[0].rawAddress.isEmpty) {
        throw GoogleDriveException('No internet connection available');
      }
    } on SocketException {
      throw GoogleDriveException('No internet connection available');
    } on TimeoutException {
      throw GoogleDriveException('Network connection timeout');
    }
  }

  /// Handle and categorize errors
  GoogleDriveException _handleError(dynamic error, String operation) {
    String message;

    if (error is SocketException) {
      message =
          'Network connection failed. Please check your internet connection.';
    } else if (error is TimeoutException) {
      message = 'Operation timed out. Please try again.';
    } else if (error is HttpException) {
      if (error.message.contains('401')) {
        message = 'Authentication failed. Please sign in again.';
      } else if (error.message.contains('403')) {
        message = 'Access denied. Please check your Google Drive permissions.';
      } else if (error.message.contains('404')) {
        message = 'File not found on Google Drive.';
      } else if (error.message.contains('429')) {
        message = 'Too many requests. Please try again later.';
      } else if (error.message.contains('500') ||
          error.message.contains('502') ||
          error.message.contains('503') ||
          error.message.contains('504')) {
        message = 'Google Drive server error. Please try again later.';
      } else {
        message = 'Google Drive error: ${error.message}';
      }
    } else if (error is GoogleDriveException) {
      return error;
    } else {
      message = '$operation failed: ${error.toString()}';
    }

    return GoogleDriveException(message);
  }
}

/// Result of backup upload operation
class BackupResult {
  final bool success;
  final String? fileId;
  final String? fileName;
  final DateTime? uploadTime;
  final int? fileSize;
  final String? error;

  BackupResult({
    required this.success,
    this.fileId,
    this.fileName,
    this.uploadTime,
    this.fileSize,
    this.error,
  });
}

/// Result of backup download operation
class DownloadResult {
  final bool success;
  final List<int>? contentBytes;
  final String? fileName;
  final int? fileSize;
  final DateTime? createdTime;
  final Map<String, String>? metadata;
  final String? error;

  DownloadResult({
    required this.success,
    this.contentBytes,
    this.fileName,
    this.fileSize,
    this.createdTime,
    this.metadata,
    this.error,
  });
}

/// Information about a backup file
class BackupFileInfo {
  final String id;
  final String name;
  final int size;
  final DateTime? createdTime;
  final DateTime? modifiedTime;
  final Map<String, String> properties;

  BackupFileInfo({
    required this.id,
    required this.name,
    required this.size,
    this.createdTime,
    this.modifiedTime,
    required this.properties,
  });

  int get contactCount => int.tryParse(properties['contact_count'] ?? '0') ?? 0;
  String get appVersion => properties['app_version'] ?? 'Unknown';
  String get deviceInfo => properties['device_info'] ?? 'Unknown';
  DateTime? get backupTimestamp {
    final timestampStr = properties['backup_timestamp'];
    if (timestampStr != null) {
      return DateTime.tryParse(timestampStr);
    }
    return createdTime;
  }
}

/// Storage quota information
class StorageInfo {
  final int totalBytes;
  final int usedBytes;
  final String userEmail;

  StorageInfo({
    required this.totalBytes,
    required this.usedBytes,
    required this.userEmail,
  });

  int get availableBytes => totalBytes - usedBytes;
  double get usagePercentage =>
      totalBytes > 0 ? (usedBytes / totalBytes) * 100 : 0;

  String get totalFormatted => _formatBytes(totalBytes);
  String get usedFormatted => _formatBytes(usedBytes);
  String get availableFormatted => _formatBytes(availableBytes);

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}

/// Custom exception for Google Drive errors
class GoogleDriveException implements Exception {
  final String message;
  GoogleDriveException(this.message);

  @override
  String toString() => 'GoogleDriveException: $message';
}
