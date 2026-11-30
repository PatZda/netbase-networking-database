import 'dart:io';
import 'dart:convert';
import 'package:archive/archive.dart';
import 'package:excel/excel.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:file_selector/file_selector.dart' as fs;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import '../models/category.dart';
import '../models/contact.dart';
import '../models/tag.dart';
import '../providers/xlsx_style_provider.dart';

class ExportImportService {
  static const MethodChannel _fileExportChannel =
      MethodChannel('com.netbase.app/file_export');
  static const String localFolderName = 'NetBase';

  static const List<String> xlsxContactHeaders = [
    'ID (leave empty for new)',
    'First Name',
    'Last Name',
    'Email',
    'Phone',
    'Company',
    'Job Title',
    'Address',
    'Website',
    'Notes',
    'Tags (separate with comma)',
    'Category ID',
    'Created At',
    'Updated At',
    'Is Favorite',
    'Emoji',
    'Social Links'
  ];

  static const List<String> defaultTagNames = [
    'Personal',
    'Work',
    'Family',
    'Friends',
    'Business'
  ];
  static bool _validateXlsxHeaders(List<String> headers) {
    if (headers.isEmpty) return false;
    if (headers.first.isNotEmpty && headers.first.codeUnitAt(0) == 0xFEFF) {
      headers[0] = headers.first.substring(1);
    }

    final normalized = headers.map((h) => h.trim().toLowerCase()).toList();
    final required = xlsxContactHeaders.map((h) => h.toLowerCase()).toList();

    // Allow backward compatibility or Google Sheets truncating empty trailing headers
    // 15 was the length before 'Emoji' and 'Social Links' were added.
    if (normalized.length < 15) return false;

    final checkLength = normalized.length < required.length
        ? normalized.length
        : required.length;

    for (int i = 0; i < checkLength; i++) {
      if (i == 0 &&
          (normalized[i] == 'id' ||
              normalized[i] == 'id (leave empty for new)')) {
        continue;
      }
      if (i == 10 &&
          (normalized[i] == 'tags' ||
              normalized[i] == 'tag ids' ||
              normalized[i] == 'tags (separate with comma)')) {
        continue;
      }
      if (normalized[i] != required[i]) {
        return false;
      }
    }
    return true;
  }

  static List<String> _parseXlsxTagReferences(
      String value,
      List<Tag> importedTags,
      Map<String, Tag> tagsById,
      Map<String, Tag> tagsByName,
      {required bool preserveUnknownAsId}) {
    final tagIds = <String>[];
    final tokens = value
        .split(RegExp(r'[;,]\s*'))
        .map((token) => token.trim())
        .where((token) => token.isNotEmpty && token != 'null');

    for (final token in tokens) {
      final existingById = tagsById[token];
      if (existingById != null) {
        tagIds.add(existingById.id);
        continue;
      }

      final existingByName = tagsByName[token.toLowerCase()];
      if (existingByName != null) {
        tagIds.add(existingByName.id);
        continue;
      }

      final tag = preserveUnknownAsId
          ? Tag(id: token, name: token, color: TagColors.getRandomColor())
          : Tag(name: token, color: TagColors.getRandomColor());
      importedTags.add(tag);
      tagsById[tag.id] = tag;
      tagsByName[tag.name.toLowerCase()] = tag;
      tagIds.add(tag.id);
    }

    return tagIds.toSet().toList();
  }

  static DateTime _parseDateFlexible(String value) {
    final v = value.trim();
    if (v.isEmpty || v == 'null') return DateTime.now();
    // Try ISO 8601
    try {
      return DateTime.parse(v);
    } catch (_) {}
    // Try epoch millis
    try {
      final ms = int.parse(v);
      return DateTime.fromMillisecondsSinceEpoch(ms);
    } catch (_) {}
    // Fallback
    return DateTime.now();
  }

  static bool _parseBoolFlexible(String value) {
    final v = value.trim().toLowerCase();
    if (v.isEmpty || v == 'null') {
      return false; // empty field = unset boolean = false
    }
    if (v == 'true' || v == '1') return true;
    if (v == 'false' || v == '0') return false;
    throw FormatException(
        'Invalid boolean value: "$value". Expected "true", "false", "1", or "0".');
  }

  // Export contacts to Excel (.xlsx) with two sheets: Contacts and Tags
  static Future<String?> exportContactsToXLSX(
    List<Contact> contacts,
    List<Tag> tags, {
    List<Category>? categories,
    XlsxStyleConfig? styleConfig,
  }) async {
    try {
      final bytes = await generateXLSXBytes(
        contacts,
        tags,
        categories: categories,
        styleConfig: styleConfig,
      );

      final timestamp = DateTime.now();
      final suggestedName =
          'netbase_contacts_${timestamp.year}${timestamp.month.toString().padLeft(2, '0')}${timestamp.day.toString().padLeft(2, '0')}_${timestamp.hour.toString().padLeft(2, '0')}${timestamp.minute.toString().padLeft(2, '0')}${timestamp.second.toString().padLeft(2, '0')}.xlsx';
      final data = Uint8List.fromList(bytes);
      const mimeType =
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

      if (Platform.isAndroid) {
        final savedPath = await _fileExportChannel.invokeMethod<String>(
          'saveXlsxToDownloads',
          {
            'fileName': suggestedName,
            'bytes': data,
          },
        );
        if (savedPath == null || savedPath.isEmpty) {
          throw Exception('Android did not return a saved file location');
        }
        return savedPath;
      }

      if (Platform.isIOS) {
        final documentsDir = await getApplicationDocumentsDirectory();
        final netBaseDir =
            Directory(path.join(documentsDir.path, localFolderName));
        await netBaseDir.create(recursive: true);
        final outPath = path.join(netBaseDir.path, suggestedName);
        await File(outPath).writeAsBytes(data, flush: true);
        return outPath;
      }

      const fileType =
          fs.XTypeGroup(label: 'Excel Files', extensions: ['xlsx']);
      final saveLocation = await fs.getSaveLocation(
        suggestedName: suggestedName,
        acceptedTypeGroups: [fileType],
      );
      if (saveLocation == null) {
        return null;
      }
      final xFile =
          fs.XFile.fromData(data, mimeType: mimeType, name: suggestedName);
      await xFile.saveTo(saveLocation.path);
      return saveLocation.path;
    } catch (e) {
      throw Exception('Failed to export contacts to XLSX: $e');
    }
  }

  static Future<List<int>> generateXLSXBytes(
    List<Contact> contacts,
    List<Tag> tags, {
    List<Category>? categories,
    XlsxStyleConfig? styleConfig,
  }) async {
    final excel = Excel.createExcel();

    final headerStyle = CellStyle(
      bold: true,
      backgroundColorHex: styleConfig?.headerBgHex ?? '#EEEEEE',
      fontColorHex: styleConfig?.headerFontHex ?? '#000000',
    );

    CellStyle? bodyStyle;
    if (styleConfig != null) {
      if (styleConfig.bodyBgHex != null) {
        bodyStyle = CellStyle(
            backgroundColorHex: styleConfig.bodyBgHex!,
            fontColorHex: styleConfig.bodyFontHex);
      } else {
        bodyStyle = CellStyle(fontColorHex: styleConfig.bodyFontHex);
      }
    }

    // Sheet 1: Contacts
    final Sheet contactsSheet = excel['Sheet1'];
    excel.setDefaultSheet('Sheet1');
    contactsSheet.appendRow(xlsxContactHeaders);
    for (int i = 0; i < xlsxContactHeaders.length; i++) {
      contactsSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
          .cellStyle = headerStyle;
    }
    final widths = <int, double>{
      0: 18,
      1: 18,
      2: 18,
      3: 24,
      4: 18,
      5: 22,
      6: 20,
      7: 26,
      8: 22,
      9: 28,
      10: 28,
      11: 16,
      12: 20,
      13: 20,
      14: 14,
      15: 24,
      16: 44,
    };
    widths.forEach((col, w) => contactsSheet.setColWidth(col, w));
    final tagsById = {for (final tag in tags) tag.id: tag};
    int rowIndex = 1;
    for (final c in contacts) {
      contactsSheet.appendRow([
        c.id,
        c.firstName,
        c.lastName,
        c.email ?? '',
        c.phone ?? '',
        c.company ?? '',
        c.jobTitle ?? '',
        c.address ?? '',
        c.website ?? '',
        c.notes ?? '',
        _formatTagNamesForXlsx(c.tagIds, tagsById),
        c.categoryId ?? '',
        c.createdAt.toIso8601String(),
        c.updatedAt.toIso8601String(),
        c.isFavorite ? 'true' : 'false',
        c.emoji ?? '',
        _formatSocialLinksForXlsx(c.socialLinks),
      ]);
      if (bodyStyle != null) {
        for (int i = 0; i < xlsxContactHeaders.length; i++) {
          contactsSheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: i, rowIndex: rowIndex))
              .cellStyle = bodyStyle;
        }
      }
      rowIndex++;
    }

    if (bodyStyle != null) {
      for (int r = rowIndex; r < rowIndex + 200; r++) {
        for (int i = 0; i < xlsxContactHeaders.length; i++) {
          contactsSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: r))
              .cellStyle = bodyStyle;
        }
      }
    }

    // Sheet 2: Tags (only user-created, no defaults)
    final Sheet tagsSheet = excel['Tags'];
    tagsSheet.appendRow(['ID (leave empty for new)', 'Name', 'Color']);
    for (int i = 0; i < 3; i++) {
      tagsSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
          .cellStyle = headerStyle;
    }
    tagsSheet.setColWidth(0, 20);
    tagsSheet.setColWidth(1, 24);
    tagsSheet.setColWidth(2, 16);
    for (int i = 3; i <= 8; i++) {
      tagsSheet.setColWidth(i, 1);
    }
    final userTags =
        tags.where((t) => !defaultTagNames.contains(t.name)).toList();
    int tagRowIndex = 1;
    for (final t in userTags) {
      final String hexColor = _colorToHex(t.color);
      tagsSheet.appendRow([t.id, t.name, hexColor]);
      if (bodyStyle != null) {
        for (int i = 0; i < 3; i++) {
          tagsSheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: i, rowIndex: tagRowIndex))
              .cellStyle = bodyStyle;
        }
      }
      tagRowIndex++;
    }

    final bytes = excel.encode();
    if (bytes == null) {
      throw Exception('Failed to generate XLSX content');
    }
    return _finalizeXlsxBytes(
      bytes,
      tagDropdownItemCount: userTags.length,
      categoryDropdownIds: _categoryDropdownIds(categories),
      renameFrom: 'Sheet1',
      renameTo: 'Contacts',
    );
  }

  static List<String> _categoryDropdownIds(List<Category>? categories) {
    final ids = <String>{
      ...DefaultCategories.all.map((category) => category.id),
      ...?categories?.map((category) => category.id),
    };
    return ids.where((id) => id.trim().isNotEmpty).toList();
  }

  static String _formatTagNamesForXlsx(
    List<String> tagIds,
    Map<String, Tag> tagsById,
  ) {
    return tagIds
        .map((id) => tagsById[id]?.name ?? id)
        .where((value) => value.trim().isNotEmpty)
        .join('; ');
  }

  static List<int> _finalizeXlsxBytes(
    List<int> bytes, {
    required int tagDropdownItemCount,
    required List<String> categoryDropdownIds,
    required String renameFrom,
    required String renameTo,
  }) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final updatedArchive = Archive();

    for (final file in archive.files) {
      if (!file.isFile) {
        updatedArchive.addFile(ArchiveFile(file.name, 0, [])..isFile = false);
        continue;
      }

      final fileBytes = List<int>.from(file.content as List);
      if (file.name == 'xl/workbook.xml') {
        final workbookXml = utf8.decode(fileBytes);
        final updatedWorkbookXml = workbookXml.replaceFirst(
          'name="$renameFrom"',
          'name="$renameTo"',
        );
        updatedArchive.addFile(
          ArchiveFile.string(file.name, updatedWorkbookXml),
        );
        continue;
      }

      if (file.name == 'xl/worksheets/sheet1.xml') {
        final sheetXml = utf8.decode(fileBytes);
        final updatedSheetXml = _addDropdownValidations(
          sheetXml,
          tagDropdownItemCount: tagDropdownItemCount,
          categoryDropdownIds: categoryDropdownIds,
        );
        updatedArchive.addFile(
          ArchiveFile.string(file.name, updatedSheetXml),
        );
        continue;
      }

      if (file.name != 'xl/workbook.xml') {
        updatedArchive
            .addFile(ArchiveFile(file.name, fileBytes.length, fileBytes));
        continue;
      }
    }

    final updatedBytes = ZipEncoder().encode(updatedArchive);
    if (updatedBytes == null) {
      throw Exception('Failed to update XLSX sheet names');
    }
    return updatedBytes;
  }

  static String _addDropdownValidations(
    String sheetXml, {
    required int tagDropdownItemCount,
    required List<String> categoryDropdownIds,
  }) {
    final validations = <String>[];
    if (tagDropdownItemCount > 0) {
      final lastTagRow = tagDropdownItemCount + 1;
      validations.add(
        '<dataValidation type="list" allowBlank="1" showErrorMessage="0" sqref="K2:K1000">'
        '<formula1>Tags!\$B\$2:\$B\$$lastTagRow</formula1>'
        '</dataValidation>',
      );
    }
    if (categoryDropdownIds.isNotEmpty) {
      final categoriesFormula =
          '"${categoryDropdownIds.map(_escapeInlineListItem).join(',')}"';
      validations.add(
        '<dataValidation type="list" allowBlank="1" showErrorMessage="0" sqref="L2:L1000">'
        '<formula1>$categoriesFormula</formula1>'
        '</dataValidation>',
      );
    }

    if (validations.isEmpty || sheetXml.contains('<dataValidations')) {
      return sheetXml;
    }
    final validationXml = '<dataValidations count="${validations.length}">'
        '${validations.join()}'
        '</dataValidations>';
    final pageMarginsIndex = sheetXml.indexOf('<pageMargins');
    if (pageMarginsIndex != -1) {
      return sheetXml.replaceRange(
        pageMarginsIndex,
        pageMarginsIndex,
        validationXml,
      );
    }
    return sheetXml.replaceFirst('</worksheet>', '$validationXml</worksheet>');
  }

  static String _escapeInlineListItem(String value) {
    return const HtmlEscape().convert(value.replaceAll('"', '""'));
  }

  // Import contacts and tags from Excel (.xlsx) two-sheet file
  static Future<ImportResult> importContactsFromXLSX() async {
    try {
      // Desktop uses file_selector; mobile uses file_picker directly
      if (!Platform.isAndroid && !Platform.isIOS) {
        const fileType =
            fs.XTypeGroup(label: 'Excel Files', extensions: ['xlsx']);
        try {
          final xFile = await fs.openFile(acceptedTypeGroups: [fileType]);
          if (xFile != null) {
            final bytes = await xFile.readAsBytes();
            return importContactsFromXLSXBytes(bytes);
          }
        } catch (_) {
          // Fall through to file_picker
        }
      }

      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx'],
        allowMultiple: false,
      );
      if (result == null || result.files.isEmpty) {
        throw Exception('No file selected');
      }
      final file = File(result.files.single.path!);
      final bytes = await file.readAsBytes();
      return importContactsFromXLSXBytes(bytes);
    } catch (e) {
      throw Exception('Failed to import contacts from XLSX: $e');
    }
  }

  static Future<ImportResult> importLatestLocalXLSX() async {
    try {
      if (Platform.isAndroid) {
        final bytes = await _fileExportChannel.invokeMethod<Uint8List>(
          'readLatestXlsxFromDownloads',
        );
        if (bytes == null || bytes.isEmpty) {
          throw Exception('No XLSX file found in Downloads/$localFolderName');
        }
        return importContactsFromXLSXBytes(bytes);
      }

      if (Platform.isIOS) {
        final documentsDir = await getApplicationDocumentsDirectory();
        final netBaseDir =
            Directory(path.join(documentsDir.path, localFolderName));
        if (!await netBaseDir.exists()) {
          throw Exception('No $localFolderName folder found in app files');
        }

        final files = await netBaseDir
            .list()
            .where((entity) =>
                entity is File &&
                path.extension(entity.path).toLowerCase() == '.xlsx')
            .cast<File>()
            .toList();
        if (files.isEmpty) {
          throw Exception('No XLSX file found in $localFolderName');
        }

        files.sort(
          (a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()),
        );
        final bytes = await files.first.readAsBytes();
        return importContactsFromXLSXBytes(bytes);
      }

      return importContactsFromXLSX();
    } catch (e) {
      throw Exception('Failed to import latest local XLSX: $e');
    }
  }

  static Future<ImportResult> importContactsFromXLSXBytes(
      List<int> bytes) async {
    return importContactsFromXLSXBytesSync(bytes);
  }

  /// Synchronous version of [importContactsFromXLSXBytes].
  ///
  /// This can be called from a `compute()` isolate (which requires a
  /// synchronous top-level / static function). The underlying Excel decoding
  /// is CPU-bound and synchronous anyway, so the async wrapper above simply
  /// delegates here.
  static ImportResult importContactsFromXLSXBytesSync(List<int> bytes) {
    try {
      final excel = Excel.decodeBytes(bytes);

      // Read Tags sheet first so Contacts can reference tags by human-readable
      // names in the XLSX "Tags" column.
      final importedTags = <Tag>[];
      final tagsById = <String, Tag>{};
      final tagsByName = <String, Tag>{};
      if (excel.sheets.containsKey('Tags')) {
        final tagsTable = excel['Tags'];
        if (tagsTable.maxRows > 0) {
          final tagHeaders = _rowToStrings(tagsTable.row(0))
              .map((e) => e.trim().toLowerCase())
              .toList();
          // Expect: ID, Name, Color
          if (tagHeaders.length >= 3 &&
              (tagHeaders[0] == 'id' ||
                  tagHeaders[0] == 'id (leave empty for new)') &&
              tagHeaders[1] == 'name') {
            for (int r = 1; r < tagsTable.maxRows; r++) {
              final row = _rowToStrings(tagsTable.row(r));
              if (row.isEmpty || row.every((e) => e.trim().isEmpty)) continue;
              final id =
                  (row.isNotEmpty && row[0] != 'null') ? row[0].trim() : '';
              final name =
                  (row.length > 1 && row[1] != 'null') ? row[1].trim() : '';
              final colorStr =
                  (row.length > 2 && row[2] != 'null') ? row[2].trim() : '';
              final color = _parseColorFlexible(colorStr);
              if (id.isEmpty && name.isEmpty) continue;
              final tag = Tag(
                id: id.isNotEmpty ? id : null,
                name: name.isNotEmpty ? name : (id.isNotEmpty ? id : 'Tag'),
                color: color,
              );
              importedTags.add(tag);
              tagsById[tag.id] = tag;
              tagsByName[tag.name.toLowerCase()] = tag;
            }
          }
        }
      }

      // Read Contacts sheet
      final contactsTable = excel['Contacts'];
      if (contactsTable.maxRows == 0) {
        throw Exception('Contacts sheet is empty');
      }
      final contactsHeaders = _rowToStrings(contactsTable.row(0));
      if (!_validateXlsxHeaders(contactsHeaders)) {
        throw Exception('Invalid Contacts sheet format');
      }
      final tagsColumnUsesIds =
          contactsHeaders[10].trim().toLowerCase() == 'tag ids';

      final contacts = <Contact>[];
      final errors = <String>[];
      for (int r = 1; r < contactsTable.maxRows; r++) {
        try {
          final row = _rowToStrings(contactsTable.row(r));
          if (row.isEmpty || row.every((e) => e.trim().isEmpty)) continue;
          while (row.length < xlsxContactHeaders.length) {
            row.add('');
          }
          final contact = Contact(
            id: (row[0].isNotEmpty && row[0] != 'null') ? row[0] : null,
            firstName: row[1] != 'null' ? row[1] : '',
            lastName: row[2] != 'null' ? row[2] : '',
            email: (row[3].isNotEmpty && row[3] != 'null') ? row[3] : null,
            phone: (row[4].isNotEmpty && row[4] != 'null') ? row[4] : null,
            company: (row[5].isNotEmpty && row[5] != 'null') ? row[5] : null,
            jobTitle: (row[6].isNotEmpty && row[6] != 'null') ? row[6] : null,
            address: (row[7].isNotEmpty && row[7] != 'null') ? row[7] : null,
            website: (row[8].isNotEmpty && row[8] != 'null') ? row[8] : null,
            notes: (row[9].isNotEmpty && row[9] != 'null') ? row[9] : null,
            tagIds: (row[10].isNotEmpty && row[10] != 'null')
                ? _parseXlsxTagReferences(
                    row[10],
                    importedTags,
                    tagsById,
                    tagsByName,
                    preserveUnknownAsId: tagsColumnUsesIds,
                  )
                : [],
            categoryId:
                (row[11].isNotEmpty && row[11] != 'null') ? row[11] : null,
            createdAt: _parseDateFlexible(row[12]),
            updatedAt: _parseDateFlexible(row[13]),
            isFavorite: _parseBoolFlexible(row[14]),
            emoji: (row[15].isNotEmpty && row[15] != 'null') ? row[15] : null,
            socialLinks:
                _parseSocialLinksFlexible(row.length > 16 ? row[16] : ''),
          );
          contacts.add(contact);
        } catch (e) {
          errors.add('Row ${r + 1}: $e');
        }
      }

      // Ensure tags referenced in contacts exist
      final definedTagIds = importedTags.map((t) => t.id).toSet();
      final referencedIds = contacts.expand((c) => c.tagIds).toSet();
      final missingIds = referencedIds.difference(definedTagIds);
      for (final id in missingIds) {
        importedTags
            .add(Tag(id: id, name: id, color: TagColors.getRandomColor()));
      }

      return ImportResult(
        contacts: contacts,
        tags: importedTags,
        errors: errors,
        totalRows: contacts.length,
      );
    } catch (e) {
      throw Exception('Failed to import XLSX content: $e');
    }
  }

  static List<String> _rowToStrings(List<Data?> rowCells) {
    return rowCells.map((cell) {
      if (cell == null || cell.value == null) {
        return '';
      }
      final val = cell.value;
      if (val is String) {
        return val.trim();
      }
      final str = val.toString().trim();
      return str == 'null' ? '' : str;
    }).toList();
  }

  static String _formatSocialLinksForXlsx(Map<String, String> links) {
    if (links.isEmpty) return '';
    return jsonEncode(links);
  }

  /// Parses social links from the XLSX cell. Attempts JSON decode first,
  /// then falls back to the older `key: value; ...` shape.
  static Map<String, String> _parseSocialLinksFlexible(String value) {
    final v = value.trim();
    if (v.isEmpty) return const {};

    // Try JSON format first (current export format)
    try {
      final decoded = jsonDecode(v);
      if (decoded is Map) {
        return decoded
            .map((key, val) => MapEntry(key.toString(), val?.toString() ?? ''));
      }
    } catch (_) {
      // Fall through to the older "Platform: URL; ..." shape.
    }

    final out = <String, String>{};
    final pairs = v.split(RegExp(r'[;\n]\s*'));
    for (final p in pairs) {
      final idx = p.indexOf(':');
      if (idx <= 0) continue;
      final key = p.substring(0, idx).trim();
      final val = p.substring(idx + 1).trim();
      if (key.isNotEmpty && val.isNotEmpty) {
        out[key] = val;
      }
    }
    return out;
  }

  static String _colorToHex(Color color) {
    final v = color.toARGB32() & 0xFFFFFF;
    return '#${v.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  static Color _parseColorFlexible(String value) {
    final v = value.trim();
    if (v.isEmpty) return TagColors.getRandomColor();
    // Hex like #RRGGBB
    final hex = v.startsWith('#') ? v.substring(1) : v;
    final hexOk = RegExp(r'^[0-9a-fA-F]{6}$');
    if (hexOk.hasMatch(hex)) {
      final numVal = int.parse(hex, radix: 16);
      return Color(0xFF000000 | numVal);
    }
    // Try integer value
    try {
      final numVal = int.parse(v);
      return Color(numVal);
    } catch (_) {}
    return TagColors.getRandomColor();
  }
}

// Import result class
class ImportResult {
  final List<Contact> contacts;
  final List<Tag> tags;
  final List<String> errors;
  final int totalRows;

  ImportResult({
    required this.contacts,
    required this.tags,
    required this.errors,
    required this.totalRows,
  });

  int get successCount => contacts.length;
  int get errorCount => errors.length;
  bool get hasErrors => errors.isNotEmpty;
  double get successRate => totalRows > 0 ? successCount / totalRows : 0.0;
}
