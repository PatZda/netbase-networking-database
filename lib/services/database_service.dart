import 'package:sqflite/sqflite.dart' show Transaction;

import '../models/contact.dart';
import '../models/tag.dart';
import '../models/category.dart';
import '../models/note.dart';
import 'database_helper.dart';

class DatabaseService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // Contact operations
  Future<String> insertContact(Contact contact) async {
    await _dbHelper.insert(DatabaseHelper.contactsTable, contact.toMap());
    return contact.id;
  }

  Future<String> upsertContact(Contact contact) async {
    final updatedRows = await updateContact(contact);
    if (updatedRows == 0) {
      await insertContact(contact);
    }
    return contact.id;
  }

  Future<void> importContactsAndTags({
    required List<Contact> contacts,
    required List<Tag> tags,
  }) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      await _importTagsInTransaction(txn, tags);
      await _importContactsInTransaction(txn, contacts, tags);
    });
  }

  /// Import / upsert tags only. Deduplicates by ID then by name.
  Future<void> importTags({required List<Tag> tags}) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      await _importTagsInTransaction(txn, tags);
    });
  }

  Future<void> _importTagsInTransaction(
    Transaction txn,
    List<Tag> tags,
  ) async {
    final importedTagsById = <String, Tag>{};

    for (final tag in tags) {
      if (tag.id.trim().isEmpty) continue;
      importedTagsById.putIfAbsent(tag.id, () => tag);
    }

    for (final tag in importedTagsById.values) {
      final existingById = await txn.query(
        DatabaseHelper.tagsTable,
        columns: ['id'],
        where: 'id = ?',
        whereArgs: [tag.id],
        limit: 1,
      );
      if (existingById.isNotEmpty) continue;

      final existingByName = await txn.query(
        DatabaseHelper.tagsTable,
        columns: ['id'],
        where: 'name = ?',
        whereArgs: [tag.name],
        limit: 1,
      );
      if (existingByName.isNotEmpty) continue;

      await txn.insert(DatabaseHelper.tagsTable, tag.toMap());
    }
  }

  /// Import / upsert a batch of contacts, resolving tag IDs against existing
  /// tags in the database. Call this in small batches (e.g. 50 contacts) so
  /// the calling code can yield to the UI event loop between batches.
  Future<void> importContactsBatch({
    required List<Contact> contacts,
    required List<Tag> allTags,
  }) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      await _importContactsInTransaction(txn, contacts, allTags);
    });
  }

  Future<void> _importContactsInTransaction(
    Transaction txn,
    List<Contact> contacts,
    List<Tag> allTags,
  ) async {
    // Build a tag-ID mapping from the current DB state
    final tagIdMap = <String, String>{};
    final existingTags =
        await txn.query(DatabaseHelper.tagsTable, columns: ['id', 'name']);
    final existingById = <String, String>{};
    final existingByName = <String, String>{};
    for (final row in existingTags) {
      final id = row['id'] as String;
      final name = row['name'] as String;
      existingById[id] = id;
      existingByName[name] = id;
    }

    for (final tag in allTags) {
      if (existingById.containsKey(tag.id)) {
        tagIdMap[tag.id] = tag.id;
      } else if (existingByName.containsKey(tag.name)) {
        tagIdMap[tag.id] = existingByName[tag.name]!;
      } else {
        tagIdMap[tag.id] = tag.id;
      }
    }

    // Ensure any referenced tag IDs that are not yet mapped exist
    final referencedTagIds = contacts.expand((c) => c.tagIds).toSet();
    for (final tagId in referencedTagIds) {
      if (tagId.trim().isEmpty || tagIdMap.containsKey(tagId)) continue;
      if (existingById.containsKey(tagId)) {
        tagIdMap[tagId] = tagId;
        continue;
      }
      if (existingByName.containsKey(tagId)) {
        tagIdMap[tagId] = existingByName[tagId]!;
        continue;
      }

      final fallbackTag = Tag(
        id: tagId,
        name: tagId,
        color: TagColors.getRandomColor(),
      );
      await txn.insert(DatabaseHelper.tagsTable, fallbackTag.toMap());
      tagIdMap[tagId] = fallbackTag.id;
    }

    for (final contact in contacts) {
      final mappedTagIds = contact.tagIds
          .where((id) => id.trim().isNotEmpty)
          .map((id) => tagIdMap[id] ?? id)
          .toSet()
          .toList();
      final mappedContact = contact.copyWith(
        tagIds: mappedTagIds,
        updatedAt: contact.updatedAt,
      );
      final updatedRows = await txn.update(
        DatabaseHelper.contactsTable,
        mappedContact.toMap(),
        where: 'id = ?',
        whereArgs: [mappedContact.id],
      );
      if (updatedRows == 0) {
        await txn.insert(
          DatabaseHelper.contactsTable,
          mappedContact.toMap(),
        );
      }
    }
  }

  Future<List<Contact>> getAllContacts() async {
    final maps = await _dbHelper.query(
      DatabaseHelper.contactsTable,
      orderBy: 'firstName ASC, lastName ASC',
    );
    return maps.map((map) => Contact.fromMap(map)).toList();
  }

  Future<Contact?> getContactById(String id) async {
    final maps = await _dbHelper.query(
      DatabaseHelper.contactsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Contact.fromMap(maps.first);
    }
    return null;
  }

  Future<List<Contact>> searchContacts(String query) async {
    final maps = await _dbHelper.query(
      DatabaseHelper.contactsTable,
      where:
          'firstName LIKE ? OR lastName LIKE ? OR email LIKE ? OR phone LIKE ? OR company LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%', '%$query%', '%$query%'],
      orderBy: 'firstName ASC, lastName ASC',
    );
    return maps.map((map) => Contact.fromMap(map)).toList();
  }

  Future<List<Contact>> getContactsByCategory(String categoryId) async {
    final maps = await _dbHelper.query(
      DatabaseHelper.contactsTable,
      where: 'categoryId = ?',
      whereArgs: [categoryId],
      orderBy: 'firstName ASC, lastName ASC',
    );
    return maps.map((map) => Contact.fromMap(map)).toList();
  }

  Future<List<Contact>> getContactsByTag(String tagId) async {
    final searchPattern = '%,$tagId,%';
    final maps = await _dbHelper.rawQuery('''
      SELECT c.* FROM ${DatabaseHelper.contactsTable} c
      WHERE ',' || c.tagIds || ',' LIKE ?
      ORDER BY c.firstName ASC, c.lastName ASC
    ''', [searchPattern]);
    return maps.map((map) => Contact.fromMap(map)).toList();
  }

  Future<List<Contact>> getFavoriteContacts() async {
    final maps = await _dbHelper.query(
      DatabaseHelper.contactsTable,
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'firstName ASC, lastName ASC',
    );
    return maps.map((map) => Contact.fromMap(map)).toList();
  }

  Future<int> updateContact(Contact contact) async {
    return await _dbHelper.update(
      DatabaseHelper.contactsTable,
      contact.toMap(),
      where: 'id = ?',
      whereArgs: [contact.id],
    );
  }

  Future<int> deleteContact(String id) async {
    // Delete associated notes first
    await _dbHelper.delete(
      DatabaseHelper.notesTable,
      where: 'contactId = ?',
      whereArgs: [id],
    );

    // Delete the contact
    return await _dbHelper.delete(
      DatabaseHelper.contactsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Tag operations
  Future<String> insertTag(Tag tag) async {
    await _dbHelper.insert(DatabaseHelper.tagsTable, tag.toMap());
    return tag.id;
  }

  Future<List<Tag>> getAllTags() async {
    final maps = await _dbHelper.rawQuery('''
      SELECT t.*, 
        (SELECT COUNT(*) FROM ${DatabaseHelper.contactsTable} 
         WHERE ',' || tagIds || ',' LIKE '%,' || t.id || ',%') as contactCount
      FROM ${DatabaseHelper.tagsTable} t
      ORDER BY t.name ASC
    ''');
    return maps.map((map) => Tag.fromMap(map)).toList();
  }

  Future<Tag?> getTagById(String id) async {
    final maps = await _dbHelper.rawQuery('''
      SELECT t.*, 
        (SELECT COUNT(*) FROM ${DatabaseHelper.contactsTable} 
         WHERE ',' || tagIds || ',' LIKE '%,' || t.id || ',%') as contactCount
      FROM ${DatabaseHelper.tagsTable} t
      WHERE t.id = ?
    ''', [id]);
    if (maps.isNotEmpty) {
      return Tag.fromMap(maps.first);
    }
    return null;
  }

  Future<Tag?> getTagByName(String name) async {
    final maps = await _dbHelper.rawQuery('''
      SELECT t.*, 
        (SELECT COUNT(*) FROM ${DatabaseHelper.contactsTable} 
         WHERE ',' || tagIds || ',' LIKE '%,' || t.id || ',%') as contactCount
      FROM ${DatabaseHelper.tagsTable} t
      WHERE t.name = ?
    ''', [name]);
    if (maps.isNotEmpty) {
      return Tag.fromMap(maps.first);
    }
    return null;
  }

  Future<int> getTagContactCount(String tagId) async {
    final searchPattern = '%,$tagId,%';
    final result = await _dbHelper.rawQuery('''
      SELECT COUNT(*) as count FROM ${DatabaseHelper.contactsTable}
      WHERE ',' || tagIds || ',' LIKE ?
    ''', [searchPattern]);
    return result.first['count'] as int;
  }

  Future<int> updateTag(Tag tag) async {
    return await _dbHelper.update(
      DatabaseHelper.tagsTable,
      tag.toMap(),
      where: 'id = ?',
      whereArgs: [tag.id],
    );
  }

  Future<int> deleteTag(String id) async {
    final db = await _dbHelper.database;
    return await db.transaction((txn) async {
      final searchPattern = '%,$id,%';
      final now = DateTime.now().millisecondsSinceEpoch;
      await txn.rawUpdate('''
        UPDATE ${DatabaseHelper.contactsTable}
        SET tagIds = TRIM(REPLACE(',' || COALESCE(tagIds, '') || ',', ',' || ? || ',', ''), ','),
            updatedAt = ?
        WHERE ',' || COALESCE(tagIds, '') || ',' LIKE ?
      ''', [id, now, searchPattern]);

      return await txn.delete(
        DatabaseHelper.tagsTable,
        where: 'id = ?',
        whereArgs: [id],
      );
    });
  }

  // Category operations
  Future<String> insertCategory(Category category) async {
    await _dbHelper.insert(DatabaseHelper.categoriesTable, category.toMap());
    return category.id;
  }

  Future<List<Category>> getAllCategories() async {
    final maps = await _dbHelper.rawQuery('''
      SELECT cat.*, 
        (SELECT COUNT(*) FROM ${DatabaseHelper.contactsTable} 
         WHERE categoryId = cat.id) as contactCount
      FROM ${DatabaseHelper.categoriesTable} cat
      ORDER BY cat.isDefault DESC, cat.name ASC
    ''');
    return maps.map((map) => Category.fromMap(map)).toList();
  }

  Future<Category?> getCategoryById(String id) async {
    final maps = await _dbHelper.rawQuery('''
      SELECT cat.*, 
        (SELECT COUNT(*) FROM ${DatabaseHelper.contactsTable} 
         WHERE categoryId = cat.id) as contactCount
      FROM ${DatabaseHelper.categoriesTable} cat
      WHERE cat.id = ?
    ''', [id]);
    if (maps.isNotEmpty) {
      return Category.fromMap(maps.first);
    }
    return null;
  }

  Future<int> getCategoryContactCount(String categoryId) async {
    final result = await _dbHelper.rawQuery('''
      SELECT COUNT(*) as count FROM ${DatabaseHelper.contactsTable}
      WHERE categoryId = ?
    ''', [categoryId]);
    return result.first['count'] as int;
  }

  Future<int> updateCategory(Category category) async {
    return await _dbHelper.update(
      DatabaseHelper.categoriesTable,
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  Future<int> deleteCategory(String id) async {
    // Don't allow deletion of default categories
    final category = await getCategoryById(id);
    if (category?.isDefault == true) {
      throw Exception('Cannot delete default category');
    }

    final db = await _dbHelper.database;
    return await db.transaction((txn) async {
      // Move contacts to 'personal' category
      await txn.update(
        DatabaseHelper.contactsTable,
        {
          'categoryId': 'personal',
          'updatedAt': DateTime.now().millisecondsSinceEpoch,
        },
        where: 'categoryId = ?',
        whereArgs: [id],
      );

      // Delete the category
      return await txn.delete(
        DatabaseHelper.categoriesTable,
        where: 'id = ?',
        whereArgs: [id],
      );
    });
  }

  // Note operations
  Future<String> insertNote(Note note) async {
    await _dbHelper.insert(DatabaseHelper.notesTable, note.toMap());
    return note.id;
  }

  Future<List<Note>> getNotesByContactId(String contactId) async {
    final maps = await _dbHelper.query(
      DatabaseHelper.notesTable,
      where: 'contactId = ?',
      whereArgs: [contactId],
      orderBy: 'isPinned DESC, updatedAt DESC',
    );
    return maps.map((map) => Note.fromMap(map)).toList();
  }

  Future<Note?> getNoteById(String id) async {
    final maps = await _dbHelper.query(
      DatabaseHelper.notesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Note.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateNote(Note note) async {
    return await _dbHelper.update(
      DatabaseHelper.notesTable,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNote(String id) async {
    return await _dbHelper.delete(
      DatabaseHelper.notesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Utility methods
  Future<Map<String, int>> getDatabaseStats() async {
    return await _dbHelper.getDatabaseInfo();
  }

  Future<void> clearAllData() async {
    await _dbHelper.clearAllData();
  }

  Future<void> close() async {
    await _dbHelper.close();
  }
}
