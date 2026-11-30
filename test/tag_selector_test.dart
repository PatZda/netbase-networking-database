import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netbase/models/tag.dart';
import 'package:netbase/widgets/tag_selector.dart';

Widget _buildTagSelector({
  List<Tag> availableTags = const [],
  List<String> selectedTagIds = const [],
  void Function(List<String>)? onTagsChanged,
  bool allowCreate = true,
  Future<Tag> Function(String name)? onCreateTag,
}) {
  return MaterialApp(
    home: Scaffold(
      body: TagSelector(
        availableTags: availableTags,
        selectedTagIds: selectedTagIds,
        onTagsChanged: onTagsChanged ?? (_) {},
        allowCreate: allowCreate,
        onCreateTag: onCreateTag,
      ),
    ),
  );
}

void main() {
  testWidgets('renders search field and no tags when list is empty',
      (WidgetTester tester) async {
    await tester.pumpWidget(_buildTagSelector());

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('No tags found'), findsOneWidget);
    expect(find.text('Available Tags'), findsOneWidget);
  });

  testWidgets('renders available tags list', (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
      Tag(id: '2', name: 'Personal', color: Colors.green),
    ];

    await tester.pumpWidget(_buildTagSelector(availableTags: tags));

    expect(find.text('Work'), findsOneWidget);
    expect(find.text('Personal'), findsOneWidget);
    expect(find.text('No tags found'), findsNothing);
  });

  testWidgets('filters tags by search query', (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
      Tag(id: '2', name: 'Personal', color: Colors.green),
      Tag(id: '3', name: 'Workout', color: Colors.red),
    ];

    await tester.pumpWidget(_buildTagSelector(availableTags: tags));

    // Initially all three tags are visible
    expect(find.text('Work'), findsOneWidget);
    expect(find.text('Personal'), findsOneWidget);
    expect(find.text('Workout'), findsOneWidget);

    // Type "work" in search
    await tester.enterText(find.byType(TextField), 'work');
    await tester.pumpAndSettle();

    // Only "Work" and "Workout" should match (case-insensitive)
    expect(find.text('Work'), findsOneWidget);
    expect(find.text('Workout'), findsOneWidget);
    expect(find.text('Personal'), findsNothing);
  });

  testWidgets('shows create option when no matching tag exists',
      (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
    ];

    await tester.pumpWidget(_buildTagSelector(availableTags: tags));

    // Search for non-existent tag
    await tester.enterText(find.byType(TextField), 'NewProject');
    await tester.pumpAndSettle();

    // Create option should appear
    expect(find.textContaining('Create "NewProject"'), findsOneWidget);
  });

  testWidgets('does not show create option when allowCreate is false',
      (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
    ];

    await tester.pumpWidget(_buildTagSelector(
      availableTags: tags,
      allowCreate: false,
    ));

    // Search for non-existent tag
    await tester.enterText(find.byType(TextField), 'NewProject');
    await tester.pumpAndSettle();

    // Create option should NOT appear
    expect(find.textContaining('Create "NewProject"'), findsNothing);
  });

  testWidgets('create option disappears when query matches an existing tag',
      (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
      Tag(id: '2', name: 'Personal', color: Colors.green),
    ];

    await tester.pumpWidget(_buildTagSelector(availableTags: tags));

    // Search for a non-existent tag first
    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pumpAndSettle();
    expect(find.textContaining('Create "zzzz"'), findsOneWidget);

    // Clear and search for existing tag
    await tester.enterText(find.byType(TextField), 'Work');
    await tester.pumpAndSettle();
    expect(find.textContaining('Create "Work"'), findsNothing);
  });

  testWidgets('selected tags are displayed as chips', (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
      Tag(id: '2', name: 'Personal', color: Colors.green),
    ];

    await tester.pumpWidget(_buildTagSelector(
      availableTags: tags,
      selectedTagIds: ['1'],
    ));

    // "Selected Tags" label should be visible
    expect(find.text('Selected Tags'), findsOneWidget);
    // Work chip appears in both selected section and available tags → 2 widgets
    expect(find.text('Work'), findsNWidgets(2));
  });

  testWidgets('tapping create option calls onCreateTag', (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
    ];

    Tag? createdTag;
    await tester.pumpWidget(_buildTagSelector(
      availableTags: tags,
      onCreateTag: (name) async {
        createdTag = Tag(id: 'new-1', name: name, color: Colors.red);
        return createdTag!;
      },
    ));

    // Search for non-existent tag
    await tester.enterText(find.byType(TextField), 'Hobby');
    await tester.pumpAndSettle();

    // Tap the create option
    await tester.tap(find.textContaining('Create "Hobby"'));
    await tester.pumpAndSettle();

    // onCreateTag should have been called with "Hobby"
    expect(createdTag, isNotNull);
    expect(createdTag!.name, 'Hobby');
  });

  testWidgets('selecting a tag chip calls onTagsChanged', (WidgetTester tester) async {
    final tags = [
      Tag(id: '1', name: 'Work', color: Colors.blue),
    ];

    List<String>? changedTags;
    await tester.pumpWidget(_buildTagSelector(
      availableTags: tags,
      onTagsChanged: (ids) => changedTags = ids,
    ));

    // Find the FilterChip for "Work" and tap it
    await tester.tap(find.text('Work'));
    await tester.pumpAndSettle();

    // Should add "1" to selected tags
    expect(changedTags, isNotNull);
    expect(changedTags, contains('1'));
  });
}
