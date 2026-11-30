import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/category.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;
  static const String _databaseName = 'netbase.db';
  static const int _databaseVersion = 3;

  // Table names
  static const String contactsTable = 'contacts';
  static const String tagsTable = 'tags';
  static const String categoriesTable = 'categories';
  static const String notesTable = 'notes';
  static const String contactTagsTable = 'contact_tags';

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onOpen: _onOpen,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onOpen(Database db) async {
    try {
      final columns = await db.rawQuery('PRAGMA table_info($contactsTable)');
      final hasSocial = columns.any((row) {
        final name = row['name'];
        return name != null && name.toString() == 'socialLinks';
      });
      if (!hasSocial) {
        await db
            .execute('ALTER TABLE $contactsTable ADD COLUMN socialLinks TEXT');
      }
      final hasEmoji = columns.any((row) {
        final name = row['name'];
        return name != null && name.toString() == 'emoji';
      });
      if (!hasEmoji) {
        await db.execute('ALTER TABLE $contactsTable ADD COLUMN emoji TEXT');
      }
    } catch (_) {}
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create contacts table
    await db.execute('''
      CREATE TABLE $contactsTable (
        id TEXT PRIMARY KEY,
        firstName TEXT NOT NULL,
        lastName TEXT NOT NULL,
        email TEXT,
        phone TEXT,
        company TEXT,
        jobTitle TEXT,
        address TEXT,
        website TEXT,
        notes TEXT,
        tagIds TEXT,
        categoryId TEXT,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL,
        isFavorite INTEGER NOT NULL DEFAULT 0,
        profileImagePath TEXT,
        socialLinks TEXT,
        emoji TEXT,
        FOREIGN KEY (categoryId) REFERENCES $categoriesTable (id)
      )
    ''');

    // Create tags table
    await db.execute('''
      CREATE TABLE $tagsTable (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL UNIQUE,
        description TEXT,
        color INTEGER NOT NULL,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL
      )
    ''');

    // Create categories table
    await db.execute('''
      CREATE TABLE $categoriesTable (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL UNIQUE,
        description TEXT,
        iconCodePoint INTEGER NOT NULL,
        iconFontFamily TEXT,
        color INTEGER NOT NULL,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL,
        isDefault INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // Create notes table
    await db.execute('''
      CREATE TABLE $notesTable (
        id TEXT PRIMARY KEY,
        contactId TEXT NOT NULL,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL,
        isPinned INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (contactId) REFERENCES $contactsTable (id) ON DELETE CASCADE
      )
    ''');

    // Create contact_tags junction table
    await db.execute('''
      CREATE TABLE $contactTagsTable (
        contactId TEXT NOT NULL,
        tagId TEXT NOT NULL,
        PRIMARY KEY (contactId, tagId),
        FOREIGN KEY (contactId) REFERENCES $contactsTable (id) ON DELETE CASCADE,
        FOREIGN KEY (tagId) REFERENCES $tagsTable (id) ON DELETE CASCADE
      )
    ''');

    // Create indexes for better performance
    await db.execute(
        'CREATE INDEX idx_contacts_firstName ON $contactsTable (firstName)');
    await db.execute(
        'CREATE INDEX idx_contacts_lastName ON $contactsTable (lastName)');
    await db
        .execute('CREATE INDEX idx_contacts_email ON $contactsTable (email)');
    await db.execute(
        'CREATE INDEX idx_contacts_categoryId ON $contactsTable (categoryId)');
    await db.execute(
        'CREATE INDEX idx_contacts_isFavorite ON $contactsTable (isFavorite)');
    await db
        .execute('CREATE INDEX idx_notes_contactId ON $notesTable (contactId)');
    await db.execute(
        'CREATE INDEX idx_contact_tags_contactId ON $contactTagsTable (contactId)');
    await db.execute(
        'CREATE INDEX idx_contact_tags_tagId ON $contactTagsTable (tagId)');

    // Insert default categories
    await _insertDefaultCategories(db);

    // Insert example contact and tags on first launch
    await _insertExampleData(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades here
    if (oldVersion < newVersion) {
      if (oldVersion < 2) {
        try {
          await db.execute(
              'ALTER TABLE $contactsTable ADD COLUMN socialLinks TEXT');
        } catch (_) {}
      }
      if (oldVersion < 3) {
        try {
          await db.execute('ALTER TABLE $contactsTable ADD COLUMN emoji TEXT');
        } catch (_) {}
      }
    }
  }

  Future<void> _insertDefaultCategories(Database db) async {
    final defaultCategories = DefaultCategories.all;
    for (final category in defaultCategories) {
      await db.insert(
        categoriesTable,
        category.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
  }

  Future<void> _insertExampleData(Database db) async {
    final now = DateTime.now().millisecondsSinceEpoch;

    // Create 'Important' tag
    final tagImportantId = 'tag-important-demo';
    await db.insert(
      tagsTable,
      {
        'id': tagImportantId,
        'name': 'Important',
        'color': 0xFFE53935, // Red
        'createdAt': now,
        'updatedAt': now,
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );

    // Create 'Home renovation' tag
    final tagHomeRenovationId = 'tag-home-renovation-demo';
    await db.insert(
      tagsTable,
      {
        'id': tagHomeRenovationId,
        'name': 'Home renovation',
        'color': 0xFF1E88E5, // Blue
        'createdAt': now,
        'updatedAt': now,
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );

    // Create 'John Example' contact
    final contactJohnId = 'contact-john-demo';
    await db.insert(
      contactsTable,
      {
        'id': contactJohnId,
        'firstName': 'John',
        'lastName': 'Example',
        'email': 'john.example@netbase.com',
        'phone': '+1 555-0198',
        'company': 'NetBase',
        'jobTitle': 'Demo User',
        'notes':
            'This is an example contact automatically generated to show you how the app works. You can safely delete it.',
        'tagIds': '$tagImportantId,$tagHomeRenovationId',
        'createdAt': now,
        'updatedAt': now,
        'isFavorite': 1,
        'socialLinks': '{}',
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );

    // Map tags to contact in the junction table
    await db.insert(
      contactTagsTable,
      {'contactId': contactJohnId, 'tagId': tagImportantId},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
    await db.insert(
      contactTagsTable,
      {'contactId': contactJohnId, 'tagId': tagHomeRenovationId},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  // Generic CRUD operations
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(table, data);
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    final db = await database;
    return await db.query(
      table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  Future<int> update(
    String table,
    Map<String, dynamic> data, {
    String? where,
    List<dynamic>? whereArgs,
  }) async {
    final db = await database;
    return await db.update(table, data, where: where, whereArgs: whereArgs);
  }

  Future<int> delete(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
  }) async {
    final db = await database;
    return await db.delete(table, where: where, whereArgs: whereArgs);
  }

  Future<List<Map<String, dynamic>>> rawQuery(String sql,
      [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawQuery(sql, arguments);
  }

  Future<int> rawDelete(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawDelete(sql, arguments);
  }

  Future<int> rawInsert(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawInsert(sql, arguments);
  }

  Future<int> rawUpdate(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawUpdate(sql, arguments);
  }

  // Close database
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }

  // Clear all data
  Future<void> clearAllData() async {
    debugPrint('DatabaseHelper: Starting clearAllData...');
    final db = await database;
    await db.transaction((txn) async {
      // Disable foreign keys temporarily to ensure we can delete everything without constraint errors
      // although deleting in order should work, this is safer for a "nuke" operation
      await txn.execute('PRAGMA foreign_keys = OFF');

      try {
        debugPrint('DatabaseHelper: Deleting data from tables...');
        await txn.delete(contactTagsTable);
        await txn.delete(notesTable);
        await txn.delete(contactsTable);
        await txn.delete(tagsTable);
        await txn.delete(categoriesTable);

        debugPrint('DatabaseHelper: Re-inserting default categories...');
        final defaultCategories = DefaultCategories.all;
        for (final category in defaultCategories) {
          await txn.insert(
            categoriesTable,
            category.toMap(),
            conflictAlgorithm: ConflictAlgorithm.ignore,
          );
        }
      } finally {
        // Re-enable foreign keys
        await txn.execute('PRAGMA foreign_keys = ON');
      }
    });
    debugPrint('DatabaseHelper: clearAllData completed.');
  }

  // Get database info
  Future<Map<String, int>> getDatabaseInfo() async {
    final db = await database;
    final contactsCount = Sqflite.firstIntValue(
            await db.rawQuery('SELECT COUNT(*) FROM $contactsTable')) ??
        0;
    final tagsCount = Sqflite.firstIntValue(
            await db.rawQuery('SELECT COUNT(*) FROM $tagsTable')) ??
        0;
    final categoriesCount = Sqflite.firstIntValue(
            await db.rawQuery('SELECT COUNT(*) FROM $categoriesTable')) ??
        0;
    final notesCount = Sqflite.firstIntValue(
            await db.rawQuery('SELECT COUNT(*) FROM $notesTable')) ??
        0;

    return {
      'contacts': contactsCount,
      'tags': tagsCount,
      'categories': categoriesCount,
      'notes': notesCount,
    };
  }
}
