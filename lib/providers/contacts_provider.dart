import 'dart:async';

import 'package:flutter/foundation.dart' hide Category;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';
import '../models/contact.dart';
import '../models/tag.dart';
import '../models/category.dart';
import '../services/database_service.dart';
import '../services/export_import_service.dart';
import '../services/google_signin_service.dart';
import '../services/google_drive_service.dart';
import '../providers/xlsx_style_provider.dart';

class ContactsProvider extends ChangeNotifier {
  static const String _autoBackupEnabledKey = 'google_drive_auto_backup_v1';
  static const String _lastBackupTimeKey = 'google_drive_last_backup_time_v1';
  static const Duration _autoBackupDelay = Duration(seconds: 8);

  final DatabaseService _databaseService = DatabaseService();
  final GoogleSignInService _googleSignInService = GoogleSignInService();
  final GoogleDriveService _googleDriveService = GoogleDriveService();

  List<Contact> _contacts = [];
  List<Tag> _tags = [];
  List<Category> _categories = [];

  int _dataGeneration = 0;

  String _searchQuery = '';
  String? _selectedCategoryId;
  String? _selectedTagId;
  bool _showFavoritesOnly = false;
  bool _isLoading = false;
  String? _error;

  // Google Drive backup states
  bool _isGoogleSignedIn = false;
  String? _googleUserEmail;
  bool _isBackupInProgress = false;
  bool _isRestoreInProgress = false;
  List<BackupFileInfo> _backupFiles = [];
  DateTime? _lastBackupTime;
  String? _backupError;
  bool _isAutoBackupEnabled = false;
  bool _isAutoBackupPending = false;
  bool _isAutoBackupRunning = false;
  bool _googleDriveAllowed = !AppConfig.isCommunity;
  Timer? _autoBackupTimer;

  // Getters
  List<Contact> get contacts => _filteredContacts;
  List<Contact> get allContacts => _contacts;
  List<Tag> get tags => _tagsWithContactCounts;
  List<Category> get categories => _categories;
  String get searchQuery => _searchQuery;
  String? get selectedCategoryId => _selectedCategoryId;
  String? get selectedTagId => _selectedTagId;
  bool get showFavoritesOnly => _showFavoritesOnly;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Google Drive backup getters
  bool get isGoogleSignedIn => _isGoogleSignedIn;
  String? get googleUserEmail => _googleUserEmail;
  bool get isBackupInProgress => _isBackupInProgress;
  bool get isRestoreInProgress => _isRestoreInProgress;
  List<BackupFileInfo> get backupFiles => _backupFiles;
  DateTime? get lastBackupTime => _lastBackupTime;
  String? get backupError => _backupError;
  bool get isAutoBackupEnabled => _isAutoBackupEnabled;
  bool get isAutoBackupPending => _isAutoBackupPending;
  bool get isAutoBackupRunning => _isAutoBackupRunning;
  bool get googleDriveAllowed => _googleDriveAllowed;

  List<Contact> get _filteredContacts {
    List<Contact> filtered = List.from(_contacts);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((contact) {
        final query = _searchQuery.toLowerCase();
        return contact.fullName.toLowerCase().contains(query) ||
            (contact.email?.toLowerCase().contains(query) ?? false) ||
            (contact.phone?.toLowerCase().contains(query) ?? false) ||
            (contact.company?.toLowerCase().contains(query) ?? false) ||
            (contact.jobTitle?.toLowerCase().contains(query) ?? false) ||
            (contact.notes?.toLowerCase().contains(query) ?? false) ||
            (contact.website?.toLowerCase().contains(query) ?? false) ||
            (contact.address?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // Apply category filter
    if (_selectedCategoryId != null) {
      filtered = filtered
          .where((contact) => contact.categoryId == _selectedCategoryId)
          .toList();
    }

    // Apply tag filter
    if (_selectedTagId != null) {
      filtered = filtered
          .where((contact) => contact.tagIds.contains(_selectedTagId))
          .toList();
    }

    // Apply favorites filter
    if (_showFavoritesOnly) {
      filtered = filtered.where((contact) => contact.isFavorite).toList();
    }

    return filtered;
  }

  Future<void> setGoogleDriveAllowed(bool allowed) async {
    if (_googleDriveAllowed == allowed) return;

    _googleDriveAllowed = allowed;
    if (!allowed) {
      _autoBackupTimer?.cancel();
      _isAutoBackupPending = false;
      if (_isAutoBackupEnabled) {
        await setAutoBackupEnabled(false);
        return;
      }
    }
    notifyListeners();
  }

  List<Tag> get _tagsWithContactCounts {
    return _tags.map((tag) {
      final contactCount =
          _contacts.where((contact) => contact.tagIds.contains(tag.id)).length;
      if (tag.contactCount == contactCount) return tag;
      return tag.copyWith(
        contactCount: contactCount,
        updatedAt: tag.updatedAt,
      );
    }).toList();
  }

  // Initialize data
  Future<void> initialize() async {
    if (!AppConfig.isCommunity) await _loadDriveBackupPreferences();
    await loadContacts();
    await loadTags();
    await loadCategories();
    if (!AppConfig.isCommunity) await _checkGoogleSignInStatus();
  }

  // Contact operations
  Future<void> loadContacts() async {
    final generation = _dataGeneration;
    try {
      _setLoading(true);
      final contacts = await _databaseService.getAllContacts();
      if (generation != _dataGeneration) return;
      _contacts = contacts;
      _clearError();
    } catch (e) {
      if (generation != _dataGeneration) return;
      _setError('Failed to load contacts: $e');
    } finally {
      if (generation == _dataGeneration) {
        _setLoading(false);
      }
    }
  }

  Future<void> addContact(Contact contact) async {
    try {
      await _databaseService.insertContact(contact);
      _contacts.add(contact);
      notifyListeners();
      _scheduleAutoBackup();
    } catch (e) {
      _setError('Failed to add contact: $e');
      rethrow;
    }
  }

  Future<void> updateContact(Contact contact) async {
    try {
      await _databaseService.updateContact(contact);
      final index = _contacts.indexWhere((c) => c.id == contact.id);
      if (index != -1) {
        _contacts[index] = contact;
        notifyListeners();
        _scheduleAutoBackup();
      }
    } catch (e) {
      _setError('Failed to update contact: $e');
      rethrow;
    }
  }

  Future<void> deleteContact(String contactId) async {
    try {
      await _databaseService.deleteContact(contactId);
      _contacts.removeWhere((contact) => contact.id == contactId);
      notifyListeners();
      _scheduleAutoBackup();
    } catch (e) {
      _setError('Failed to delete contact: $e');
    }
  }

  Future<void> toggleFavorite(String contactId) async {
    try {
      final contact = _contacts.firstWhere((c) => c.id == contactId);
      final updatedContact = contact.copyWith(isFavorite: !contact.isFavorite);
      await updateContact(updatedContact);
    } catch (e) {
      _setError('Failed to toggle favorite: $e');
    }
  }

  // Tag operations
  Future<void> loadTags() async {
    final generation = _dataGeneration;
    try {
      final tags = await _databaseService.getAllTags();
      if (generation != _dataGeneration) return;
      _tags = tags;
      notifyListeners();
    } catch (e) {
      if (generation != _dataGeneration) return;
      _setError('Failed to load tags: $e');
    }
  }

  Future<void> addTag(Tag tag) async {
    try {
      await _databaseService.insertTag(tag);
      _tags.add(tag);
      notifyListeners();
      _scheduleAutoBackup();
    } catch (e) {
      _setError('Failed to add tag: $e');
    }
  }

  Future<void> updateTag(Tag tag) async {
    try {
      await _databaseService.updateTag(tag);
      final index = _tags.indexWhere((t) => t.id == tag.id);
      if (index != -1) {
        _tags[index] = tag;
        notifyListeners();
        _scheduleAutoBackup();
      }
    } catch (e) {
      _setError('Failed to update tag: $e');
    }
  }

  Future<void> deleteTag(String tagId) async {
    try {
      await _databaseService.deleteTag(tagId);
      _tags.removeWhere((tag) => tag.id == tagId);
      // Remove tag from all contacts
      for (int i = 0; i < _contacts.length; i++) {
        if (_contacts[i].tagIds.contains(tagId)) {
          final updatedTagIds =
              _contacts[i].tagIds.where((id) => id != tagId).toList();
          _contacts[i] = _contacts[i].copyWith(tagIds: updatedTagIds);
        }
      }
      notifyListeners();
      _scheduleAutoBackup();
    } catch (e) {
      _setError('Failed to delete tag: $e');
    }
  }

  // Category operations
  Future<void> loadCategories() async {
    final generation = _dataGeneration;
    try {
      final categories = await _databaseService.getAllCategories();
      if (generation != _dataGeneration) return;
      _categories = categories;
      notifyListeners();
    } catch (e) {
      if (generation != _dataGeneration) return;
      _setError('Failed to load categories: $e');
    }
  }

  Future<void> addCategory(Category category) async {
    try {
      await _databaseService.insertCategory(category);
      _categories.add(category);
      notifyListeners();
      _scheduleAutoBackup();
    } catch (e) {
      _setError('Failed to add category: $e');
    }
  }

  Future<void> updateCategory(Category category) async {
    try {
      await _databaseService.updateCategory(category);
      final index = _categories.indexWhere((c) => c.id == category.id);
      if (index != -1) {
        _categories[index] = category;
        notifyListeners();
        _scheduleAutoBackup();
      }
    } catch (e) {
      _setError('Failed to update category: $e');
    }
  }

  Future<void> deleteCategory(String categoryId) async {
    try {
      await _databaseService.deleteCategory(categoryId);
      _categories.removeWhere((category) => category.id == categoryId);
      for (int i = 0; i < _contacts.length; i++) {
        if (_contacts[i].categoryId == categoryId) {
          _contacts[i] = _contacts[i].copyWith(categoryId: 'personal');
        }
      }
      notifyListeners();
      _scheduleAutoBackup();
    } catch (e) {
      _setError('Failed to delete category: $e');
    }
  }

  // Filter operations
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategoryFilter(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  void setTagFilter(String? tagId) {
    _selectedTagId = tagId;
    notifyListeners();
  }

  void toggleFavoritesFilter() {
    _showFavoritesOnly = !_showFavoritesOnly;
    notifyListeners();
  }

  void toggleShowFavoritesOnly() {
    _showFavoritesOnly = !_showFavoritesOnly;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategoryId = null;
    _selectedTagId = null;
    _showFavoritesOnly = false;
    notifyListeners();
  }

  // Utility methods
  int get totalContacts => _contacts.length;
  int get favoriteContacts => _contacts.where((c) => c.isFavorite).length;

  List<Contact> getContactsByCategory(String categoryId) {
    return _contacts.where((c) => c.categoryId == categoryId).toList();
  }

  List<Contact> getContactsByTag(String tagId) {
    return _contacts.where((c) => c.tagIds.contains(tagId)).toList();
  }

  Contact? getContactById(String id) {
    try {
      return _contacts.firstWhere((contact) => contact.id == id);
    } catch (e) {
      return null;
    }
  }

  Tag? getTagById(String id) {
    try {
      return _tagsWithContactCounts.firstWhere((tag) => tag.id == id);
    } catch (e) {
      return null;
    }
  }

  Category? getCategoryById(String id) {
    try {
      return _categories.firstWhere((category) => category.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Tag> getTagsForContact(Contact contact) {
    return _tags.where((tag) => contact.tagIds.contains(tag.id)).toList();
  }

  // Clear all data
  Future<void> clearAllData() async {
    try {
      debugPrint('ContactsProvider: clearAllData initiated.');
      _dataGeneration++;

      // 1. Immediately clear in-memory state to reflect changes in UI
      _contacts = [];
      _tags = [];
      _categories = List<Category>.from(DefaultCategories.all);

      _searchQuery = '';
      _selectedCategoryId = null;
      _selectedTagId = null;
      _showFavoritesOnly = false;
      _isLoading = false;
      _error = null;

      notifyListeners();

      // 2. Sign out from Google to clear secure storage tokens
      if (_isGoogleSignedIn) {
        await signOutFromGoogle();
        debugPrint('ContactsProvider: Signed out from Google.');
      }

      // 3. Perform database cleanup
      await _databaseService.clearAllData();

      // 4. Verify state by reloading (should be empty)
      await loadContacts();
      await loadTags();
      await loadCategories();

      debugPrint(
          'ContactsProvider: Data cleared and state reset successfully.');
      notifyListeners();
    } catch (e) {
      debugPrint('ContactsProvider: Error clearing data: $e');
      // Even if DB clear fails, we should probably try to reload what's left
      await loadContacts();
      await loadTags();
      throw Exception('Failed to clear data: $e');
    }
  }

  // Private helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  // Export/Import functionality
  Future<String?> exportContactsToXLSX({XlsxStyleConfig? styleConfig}) async {
    try {
      XlsxStyleConfig finalStyleConfig =
          styleConfig ?? XlsxStyleConfig.styles.first;
      if (styleConfig == null) {
        final prefs = await SharedPreferences.getInstance();
        final savedIndex = prefs.getInt('xlsx_export_style') ?? 0;
        if (savedIndex >= 0 && savedIndex < XlsxExportStyle.values.length) {
          final style = XlsxExportStyle.values[savedIndex];
          finalStyleConfig =
              XlsxStyleConfig.styles.firstWhere((s) => s.style == style);
        }
      }

      return await ExportImportService.exportContactsToXLSX(
        _contacts,
        _tags,
        categories: _categories,
        styleConfig: finalStyleConfig,
      );
    } catch (e) {
      throw Exception('Failed to export contacts: $e');
    }
  }

  Future<ImportResult> importContactsFromXLSX() async {
    try {
      ImportResult result = await ExportImportService.importContactsFromXLSX();

      await _persistImportedData(result);

      return result;
    } catch (e) {
      throw Exception('Failed to import contacts: $e');
    }
  }

  Future<ImportResult> importLatestLocalXLSX() async {
    try {
      final result = await ExportImportService.importLatestLocalXLSX();

      await _persistImportedData(result);

      return result;
    } catch (e) {
      throw Exception('Failed to import latest local file: $e');
    }
  }

  // Google Drive backup methods
  Future<void> _checkGoogleSignInStatus() async {
    try {
      _isGoogleSignedIn = _googleSignInService.isSignedIn;
      if (_isGoogleSignedIn) {
        final userInfo = await _googleSignInService.getStoredUserInfo();
        _googleUserEmail = userInfo['email'];
        await _loadBackupFiles();
      }
      notifyListeners();
    } catch (e) {
      _setBackupError('Failed to check Google sign-in status: $e');
    }
  }

  Future<void> signInToGoogle() async {
    if (!_googleDriveAllowed) {
      _setBackupError('Google Drive is a Premium feature');
      return;
    }
    try {
      _clearBackupError();
      final result = await _googleSignInService.signIn();

      if (result != null) {
        _isGoogleSignedIn = true;
        _googleUserEmail = result.email;
        await _loadBackupFiles();
        if (!_isAutoBackupEnabled) {
          await _setAutoBackupEnabledValue(true);
        }
        notifyListeners();
        _scheduleAutoBackup(immediate: true);
      } else {
        _setBackupError('Failed to sign in to Google');
      }
    } catch (e) {
      _setBackupError('Failed to sign in to Google: $e');
    }
  }

  Future<void> signOutFromGoogle() async {
    try {
      await _googleSignInService.signOut();
      _isGoogleSignedIn = false;
      _googleUserEmail = null;
      _backupFiles.clear();
      _lastBackupTime = null;
      _autoBackupTimer?.cancel();
      _isAutoBackupEnabled = false;
      _isAutoBackupPending = false;
      _isAutoBackupRunning = false;
      await _setAutoBackupEnabledValue(false, notify: false);
      await _saveLastBackupTime(null);
      _clearBackupError();
      notifyListeners();
    } catch (e) {
      _setBackupError('Failed to sign out from Google: $e');
    }
  }

  Future<void> backupToGoogleDrive(
      {bool automatic = false, XlsxStyleConfig? styleConfig}) async {
    if (!_googleDriveAllowed) {
      _setBackupError('Google Drive is a Premium feature');
      if (automatic) return;
      throw Exception('Google Drive is a Premium feature');
    }
    if (!_isGoogleSignedIn) {
      _setBackupError('Please sign in to Google Drive first');
      if (automatic) return;
      return;
    }
    if (_isBackupInProgress) {
      if (automatic) return;
      throw Exception('Backup is already in progress');
    }
    if (!automatic) {
      _autoBackupTimer?.cancel();
      _isAutoBackupPending = false;
    }

    try {
      _isBackupInProgress = true;
      _clearBackupError();
      notifyListeners();

      XlsxStyleConfig finalStyleConfig =
          styleConfig ?? XlsxStyleConfig.styles.first;
      if (styleConfig == null) {
        final prefs = await SharedPreferences.getInstance();
        final savedIndex = prefs.getInt('xlsx_export_style') ?? 0;
        if (savedIndex >= 0 && savedIndex < XlsxExportStyle.values.length) {
          final style = XlsxExportStyle.values[savedIndex];
          finalStyleConfig =
              XlsxStyleConfig.styles.firstWhere((s) => s.style == style);
        }
      }

      // Export contacts to XLSX bytes
      final bytes = await ExportImportService.generateXLSXBytes(
        _contacts,
        _tags,
        categories: _categories,
        styleConfig: finalStyleConfig,
      );

      // Upload to Google Drive
      final result = await _googleDriveService.uploadBackup(
        content: bytes,
        metadata: {
          'app_version': '1.0.0',
          'device_info': 'NetBase App',
          'contact_count': _contacts.length,
          'backup_mode': automatic ? 'auto' : 'manual',
        },
      );

      if (result.success) {
        _lastBackupTime = result.uploadTime ?? DateTime.now();
        await _saveLastBackupTime(_lastBackupTime);
        await _loadBackupFiles();
      } else {
        throw Exception(result.error ?? 'Failed to upload backup');
      }
    } catch (e) {
      _setBackupError('Backup failed: $e');
      rethrow;
    } finally {
      _isBackupInProgress = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> restoreFromGoogleDrive(
      [BackupFileInfo? backupFile]) async {
    if (!_googleDriveAllowed) {
      _setBackupError('Google Drive is a Premium feature');
      throw Exception('Google Drive is a Premium feature');
    }
    if (!_isGoogleSignedIn) {
      _setBackupError('Please sign in to Google Drive first');
      throw Exception('Please sign in to Google Drive first');
    }

    try {
      _isRestoreInProgress = true;
      _clearBackupError();
      notifyListeners();

      // Download backup from Google Drive
      final result = backupFile == null
          ? await _googleDriveService.downloadLatestBackup()
          : await _googleDriveService.downloadBackup(backupFile.id);
      if (!result.success || result.contentBytes == null) {
        throw Exception(result.error ?? 'Failed to download backup');
      }

      // Yield to let the UI render the progress indicator
      await Future<void>.delayed(Duration.zero);

      // Parse XLSX content in a background isolate so the UI stays responsive
      final importResult = await compute(
        _parseXlsxInIsolate,
        result.contentBytes!,
      );

      // Yield again before heavy DB work
      await Future<void>.delayed(Duration.zero);

      await _persistImportedData(importResult, scheduleAutoBackup: false);

      return {
        'imported': importResult.contacts.length,
        'errors': importResult.errors.length,
        'totalRows': importResult.totalRows,
      };
    } catch (e) {
      _setBackupError('Restore failed: $e');
      rethrow;
    } finally {
      _isRestoreInProgress = false;
      notifyListeners();
    }
  }

  /// Top-level function for use with [compute] – parses XLSX bytes into an
  /// [ImportResult]. Must be static/top-level so it can run in an isolate.
  static ImportResult _parseXlsxInIsolate(List<int> bytes) {
    // importContactsFromXLSXBytes is CPU-heavy (excel decoding); running it
    // in an isolate prevents the main-thread jank that causes the white screen.
    return ExportImportService.importContactsFromXLSXBytesSync(bytes);
  }

  Future<void> deleteBackupFromGoogleDrive(String fileId) async {
    if (!_googleDriveAllowed) {
      _setBackupError('Google Drive is a Premium feature');
      return;
    }
    if (!_isGoogleSignedIn) {
      _setBackupError('Please sign in to Google Drive first');
      return;
    }

    try {
      _clearBackupError();
      final result = await _googleDriveService.deleteBackup(fileId);

      if (result) {
        await _loadBackupFiles();
      } else {
        throw Exception('Failed to delete backup');
      }
    } catch (e) {
      _setBackupError('Failed to delete backup: $e');
    }
  }

  Future<void> _loadBackupFiles() async {
    try {
      _backupFiles = await _googleDriveService.listBackups();
      if (_backupFiles.isNotEmpty) {
        _lastBackupTime = _backupFiles.first.modifiedTime ??
            _backupFiles.first.backupTimestamp ??
            _lastBackupTime;
        await _saveLastBackupTime(_lastBackupTime);
      }
      notifyListeners();
    } catch (e) {
      _setBackupError('Failed to load backup files: $e');
    }
  }

  Future<void> _persistImportedData(
    ImportResult result, {
    bool scheduleAutoBackup = true,
  }) async {
    // Process in batches to avoid blocking the UI for too long
    const batchSize = 50;
    final contacts = result.contacts;
    final tags = result.tags;

    // First, persist all tags (usually a small list)
    await _databaseService.importTags(tags: tags);

    // Then persist contacts in batches, yielding between each batch
    for (var i = 0; i < contacts.length; i += batchSize) {
      final end =
          (i + batchSize > contacts.length) ? contacts.length : i + batchSize;
      final batch = contacts.sublist(i, end);
      await _databaseService.importContactsBatch(
        contacts: batch,
        allTags: tags,
      );
      // Yield to let the event loop process UI frames
      await Future<void>.delayed(Duration.zero);
    }

    await loadContacts();
    await loadTags();
    if (scheduleAutoBackup) {
      _scheduleAutoBackup();
    }
  }

  void _setBackupError(String error) {
    _backupError = error;
    notifyListeners();
  }

  void _clearBackupError() {
    _backupError = null;
    notifyListeners();
  }

  Future<void> setAutoBackupEnabled(bool enabled) async {
    if (enabled && !_googleDriveAllowed) {
      throw Exception('Google Drive is a Premium feature');
    }
    if (enabled && !_isGoogleSignedIn) {
      throw Exception('Please sign in to Google Drive first');
    }
    await _setAutoBackupEnabledValue(enabled);
    if (enabled) {
      _scheduleAutoBackup(immediate: true);
    }
  }

  Future<void> _setAutoBackupEnabledValue(
    bool enabled, {
    bool notify = true,
  }) async {
    _isAutoBackupEnabled = enabled;
    if (!enabled) {
      _autoBackupTimer?.cancel();
      _isAutoBackupPending = false;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_autoBackupEnabledKey, enabled);
    if (notify) notifyListeners();
  }

  Future<void> _loadDriveBackupPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isAutoBackupEnabled = prefs.getBool(_autoBackupEnabledKey) ?? false;
    final lastBackupValue = prefs.getString(_lastBackupTimeKey);
    _lastBackupTime = lastBackupValue == null
        ? null
        : DateTime.tryParse(lastBackupValue)?.toLocal();
  }

  Future<void> _saveLastBackupTime(DateTime? value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(_lastBackupTimeKey);
    } else {
      await prefs.setString(_lastBackupTimeKey, value.toIso8601String());
    }
  }

  void _scheduleAutoBackup({bool immediate = false}) {
    if (!_googleDriveAllowed ||
        !_isAutoBackupEnabled ||
        !_isGoogleSignedIn ||
        _isRestoreInProgress) {
      return;
    }

    _autoBackupTimer?.cancel();
    _isAutoBackupPending = true;
    notifyListeners();

    _autoBackupTimer = Timer(
      immediate ? Duration.zero : _autoBackupDelay,
      _runAutoBackup,
    );
  }

  Future<void> _runAutoBackup() async {
    if (!_googleDriveAllowed ||
        !_isAutoBackupEnabled ||
        !_isGoogleSignedIn ||
        _isRestoreInProgress) {
      _isAutoBackupPending = false;
      notifyListeners();
      return;
    }
    if (_isBackupInProgress || _isAutoBackupRunning) {
      _scheduleAutoBackup();
      return;
    }

    _isAutoBackupPending = false;
    _isAutoBackupRunning = true;
    notifyListeners();

    try {
      await backupToGoogleDrive(automatic: true);
    } catch (e) {
      debugPrint('ContactsProvider: Auto backup failed: $e');
    } finally {
      _isAutoBackupRunning = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _autoBackupTimer?.cancel();
    _databaseService.close();
    super.dispose();
  }
}
