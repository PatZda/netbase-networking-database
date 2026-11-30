import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netbase/models/category.dart';
import 'package:netbase/models/contact.dart';
import 'package:netbase/models/tag.dart';
import 'package:netbase/services/export_import_service.dart';

void main() {
  test('XLSX export contains only Contacts and Tags sheets', () async {
    final bytes = await ExportImportService.generateXLSXBytes(
      [
        Contact(
          id: 'c1',
          firstName: 'Jan',
          lastName: 'Kowalski',
          createdAt: DateTime.utc(2024, 1, 1),
          updatedAt: DateTime.utc(2024, 1, 2),
        ),
      ],
      [Tag(id: 't1', name: 'Projekt', color: Colors.red)],
    );

    final workbook = Excel.decodeBytes(bytes);

    expect(workbook.sheets.keys, containsAll(['Contacts', 'Tags']));
    expect(workbook.sheets.keys, isNot(contains('Sheet1')));
    expect(workbook.sheets.length, 2);
  });

  test('XLSX export uses tag names and dropdown sources', () async {
    final bytes = await ExportImportService.generateXLSXBytes(
      [
        Contact(
          id: 'c1',
          firstName: 'Jan',
          lastName: 'Kowalski',
          tagIds: ['t1', 't2'],
          categoryId: 'work',
          createdAt: DateTime.utc(2024, 1, 1),
          updatedAt: DateTime.utc(2024, 1, 2),
        ),
      ],
      [
        Tag(id: 't1', name: 'Important', color: Colors.red),
        Tag(id: 't2', name: 'VIP', color: Colors.blue),
      ],
      categories: [
        ...DefaultCategories.all,
        Category(
          id: 'conference',
          name: 'Conference',
          icon: Icons.event,
          color: Colors.purple,
        ),
      ],
    );

    final workbook = Excel.decodeBytes(bytes);
    final contactsSheet = workbook['Contacts'];

    expect(_cellText(contactsSheet.row(0)[10]), 'Tags (separate with comma)');
    expect(_cellText(contactsSheet.row(1)[10]), 'Important; VIP');
    expect(_cellText(contactsSheet.row(0)[11]), 'Category ID');
    expect(_cellText(contactsSheet.row(1)[11]), 'work');

    final archive = ZipDecoder().decodeBytes(bytes);
    final contactsXml = utf8.decode(
      List<int>.from(
        archive.files
            .firstWhere((file) => file.name == 'xl/worksheets/sheet1.xml')
            .content as List,
      ),
    );
    expect(contactsXml, contains('<dataValidations count="2">'));
    expect(contactsXml, contains('sqref="K2:K1000"'));
    expect(contactsXml, contains('Tags!\$B\$2:\$B\$3'));
    expect(contactsXml, contains('sqref="L2:L1000"'));
    expect(
      contactsXml,
      contains(
        '<formula1>"personal,work,family,friends,business,conference"</formula1>',
      ),
    );
  });

  test('XLSX import maps tag names from Contacts sheet to tag IDs', () async {
    final bytes = await ExportImportService.generateXLSXBytes(
      [
        Contact(
          id: 'c1',
          firstName: 'Jan',
          lastName: 'Kowalski',
          tagIds: ['t1'],
          createdAt: DateTime.utc(2024, 1, 1),
          updatedAt: DateTime.utc(2024, 1, 2),
        ),
      ],
      [Tag(id: 't1', name: 'Important', color: Colors.red)],
    );

    final result = await ExportImportService.importContactsFromXLSXBytes(bytes);

    expect(result.errors, isEmpty);
    expect(result.contacts.single.tagIds, ['t1']);
    expect(result.tags.single.id, 't1');
    expect(result.tags.single.name, 'Important');
  });
}

String _cellText(Data? cell) {
  final value = cell?.value;
  if (value == null) return '';
  final text = value.toString();
  final sharedStringMatch = RegExp(r'^SharedString:<(.+)>$').firstMatch(text);
  return sharedStringMatch?.group(1) ?? text;
}
