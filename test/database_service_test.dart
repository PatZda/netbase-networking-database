import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netbase/models/category.dart';
import 'package:netbase/models/contact.dart';
import 'package:netbase/models/note.dart';
import 'package:netbase/models/tag.dart';
import 'package:netbase/services/database_helper.dart';
import 'package:netbase/services/database_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late DatabaseService databaseService;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('netbase_db_test_');
    // ignore: deprecated_member_use
    await databaseFactory.setDatabasesPath(tempDir.path);
    await DatabaseHelper().close();
    databaseService = DatabaseService();
  });

  tearDown(() async {
    await DatabaseHelper().close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('deleteTag removes only the exact tag id from contact tagIds', () async {
    await databaseService.insertTag(Tag(
      id: 't1',
      name: 'Project',
      color: Colors.red,
    ));
    await databaseService.insertTag(Tag(
      id: 't10',
      name: 'Project 10',
      color: Colors.blue,
    ));
    await databaseService.insertTag(Tag(
      id: 't2',
      name: 'Client',
      color: Colors.green,
    ));

    await databaseService.insertContact(Contact(
      id: 'c1',
      firstName: 'Jan',
      lastName: 'Kowalski',
      tagIds: ['t1', 't2'],
      categoryId: 'personal',
    ));
    await databaseService.insertContact(Contact(
      id: 'c2',
      firstName: 'Aga',
      lastName: 'Nowak',
      tagIds: ['t10', 't2'],
      categoryId: 'personal',
    ));

    final deletedRows = await databaseService.deleteTag('t1');

    final c1 = await databaseService.getContactById('c1');
    final c2 = await databaseService.getContactById('c2');
    final t1 = await databaseService.getTagById('t1');

    expect(deletedRows, 1);
    expect(c1?.tagIds, ['t2']);
    expect(c2?.tagIds, ['t10', 't2']);
    expect(t1, isNull);
  });

  test('deleteCategory moves contacts to personal in the same operation',
      () async {
    await databaseService.insertCategory(Category(
      id: 'custom',
      name: 'Custom',
      icon: Icons.work,
      color: Colors.orange,
    ));
    await databaseService.insertContact(Contact(
      id: 'c1',
      firstName: 'Jan',
      lastName: 'Kowalski',
      categoryId: 'custom',
    ));

    final deletedRows = await databaseService.deleteCategory('custom');

    final contact = await databaseService.getContactById('c1');
    final category = await databaseService.getCategoryById('custom');

    expect(deletedRows, 1);
    expect(contact?.categoryId, 'personal');
    expect(category, isNull);
  });

  test('upsertContact updates an existing contact without deleting notes',
      () async {
    await databaseService.insertContact(Contact(
      id: 'c1',
      firstName: 'Jan',
      lastName: 'Kowalski',
      categoryId: 'personal',
    ));
    await databaseService.insertNote(Note(
      id: 'n1',
      contactId: 'c1',
      title: 'Follow up',
      content: 'Call next week',
    ));

    await databaseService.upsertContact(Contact(
      id: 'c1',
      firstName: 'Jan',
      lastName: 'Nowak',
      email: 'jan.nowak@example.com',
      categoryId: 'personal',
    ));

    final contact = await databaseService.getContactById('c1');
    final notes = await databaseService.getNotesByContactId('c1');

    expect(contact?.lastName, 'Nowak');
    expect(contact?.email, 'jan.nowak@example.com');
    expect(notes.map((note) => note.id), ['n1']);
  });

  test(
      'importContactsAndTags reuses existing tag names and creates missing tags',
      () async {
    await databaseService.insertTag(Tag(
      id: 'existing-project',
      name: 'Project',
      color: Colors.red,
    ));

    await databaseService.importContactsAndTags(
      tags: [
        Tag(
          id: 'imported-project',
          name: 'Project',
          color: Colors.blue,
        ),
      ],
      contacts: [
        Contact(
          id: 'c1',
          firstName: 'Jan',
          lastName: 'Kowalski',
          tagIds: ['imported-project', 'missing-tag'],
          categoryId: 'personal',
        ),
      ],
    );

    final contact = await databaseService.getContactById('c1');
    final tags = await databaseService.getAllTags();

    expect(contact?.tagIds, ['existing-project', 'missing-tag']);
    expect(tags.where((tag) => tag.name == 'Project').length, 1);
    expect(tags.any((tag) => tag.id == 'imported-project'), false);
    expect(tags.any((tag) => tag.id == 'missing-tag'), true);
  });

  test('importContactsAndTags preserves imported contact updatedAt', () async {
    final updatedAt = DateTime.utc(2024, 5, 1, 12, 30);

    await databaseService.importContactsAndTags(
      tags: [
        Tag(
          id: 't1',
          name: 'Project',
          color: Colors.red,
        ),
      ],
      contacts: [
        Contact(
          id: 'c1',
          firstName: 'Jan',
          lastName: 'Kowalski',
          tagIds: ['t1'],
          categoryId: 'personal',
          createdAt: DateTime.utc(2024, 1, 1),
          updatedAt: updatedAt,
        ),
      ],
    );

    final contact = await databaseService.getContactById('c1');

    expect(contact?.updatedAt.millisecondsSinceEpoch,
        updatedAt.millisecondsSinceEpoch);
  });

  test('importContactsAndTags rolls back tags when contact import fails',
      () async {
    await expectLater(
      databaseService.importContactsAndTags(
        tags: [
          Tag(
            id: 'new-tag',
            name: 'New Tag',
            color: Colors.purple,
          ),
        ],
        contacts: [
          Contact(
            id: 'c1',
            firstName: 'Jan',
            lastName: 'Kowalski',
            tagIds: ['new-tag'],
            categoryId: 'missing-category',
          ),
        ],
      ),
      throwsA(isA<Exception>()),
    );

    final tag = await databaseService.getTagById('new-tag');
    final contact = await databaseService.getContactById('c1');

    expect(tag, isNull);
    expect(contact, isNull);
  });
}
