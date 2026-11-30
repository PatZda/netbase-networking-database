import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../models/tag.dart';
import '../utils/color_utils.dart';

class TagSelector extends StatefulWidget {
  final List<Tag> availableTags;
  final List<String> selectedTagIds;
  final Function(List<String>) onTagsChanged;
  final bool allowCreate;
  final Future<Tag> Function(String name)? onCreateTag;

  const TagSelector({
    super.key,
    required this.availableTags,
    required this.selectedTagIds,
    required this.onTagsChanged,
    this.allowCreate = true,
    this.onCreateTag,
  });

  @override
  State<TagSelector> createState() => _TagSelectorState();
}

class _TagSelectorState extends State<TagSelector> {
  final TextEditingController _searchController = TextEditingController();
  List<Tag> _filteredTags = [];
  bool _showCreateOption = false;

  @override
  void initState() {
    super.initState();
    _filteredTags = _getFilteredTags();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void didUpdateWidget(covariant TagSelector oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Early return jeśli lista się nie zmieniła
    if (widget.availableTags == oldWidget.availableTags) return;

    // Check if any tag IDs changed (added/removed)
    final oldIds = oldWidget.availableTags.map((t) => t.id).toSet();
    final newIds = widget.availableTags.map((t) => t.id).toSet();
    if (oldIds == newIds) return;

    setState(() {
      _filteredTags = _getFilteredTags();
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  List<Tag> _getFilteredTags() {
    final query = _searchController.text.toLowerCase().trim();
    if (query.isEmpty) {
      return widget.availableTags;
    }
    return widget.availableTags
        .where((tag) => tag.name.toLowerCase().contains(query))
        .toList();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase().trim();
    setState(() {
      _filteredTags = _getFilteredTags();
      _showCreateOption = query.isNotEmpty &&
          widget.allowCreate &&
          !widget.availableTags.any((tag) => tag.name.toLowerCase() == query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search field
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            labelText: s.searchOrCreateTags,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    onPressed: () {
                      _searchController.clear();
                    },
                    icon: const Icon(Icons.clear),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 12),

        // Selected tags
        if (widget.selectedTagIds.isNotEmpty) ...[
          Text(
            s.selectedTags,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: widget.selectedTagIds.map((tagId) {
              final tag = widget.availableTags.firstWhere(
                (t) => t.id == tagId,
                orElse: () => Tag(
                  id: tagId,
                  name: '?',
                  color: Colors.grey,
                  createdAt: DateTime.now(),
                  updatedAt: DateTime.now(),
                ),
              );

              return Chip(
                label: Text(
                  tag.name,
                  style: TextStyle(
                    color: getContrastColor(tag.color),
                    fontSize: 12,
                  ),
                ),
                backgroundColor: tag.color,
                deleteIcon: Icon(
                  Icons.close,
                  size: 16,
                  color: getContrastColor(tag.color),
                ),
                onDeleted: () => _removeTag(tagId),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],

        // Available tags
        Text(
          s.availableTags,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),

        // Create new tag option
        if (_showCreateOption) ...[
          InkWell(
            onTap: () => _createNewTag(_searchController.text.trim()),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).primaryColor,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.add,
                    size: 16,
                    color: Theme.of(context).primaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    s.createTagNamed(_searchController.text.trim()),
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],

        // Tag list
        if (_filteredTags.isEmpty && !_showCreateOption)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              s.noTagsFound,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).hintColor,
                  ),
              textAlign: TextAlign.center,
            ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: _filteredTags.map((tag) {
              final isSelected = widget.selectedTagIds.contains(tag.id);

              return FilterChip(
                label: Text(
                  tag.name,
                  style: TextStyle(
                    color: isSelected
                        ? getContrastColor(tag.color)
                        : Theme.of(context).textTheme.bodyMedium?.color,
                    fontSize: 12,
                  ),
                ),
                selected: isSelected,
                selectedColor: tag.color,
                backgroundColor: tag.color.withValues(alpha: 0.1),
                checkmarkColor: isSelected ? getContrastColor(tag.color) : null,
                onSelected: (selected) {
                  if (selected) {
                    _addTag(tag.id);
                  } else {
                    _removeTag(tag.id);
                  }
                },
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              );
            }).toList(),
          ),
      ],
    );
  }

  void _addTag(String tagId) {
    if (!widget.selectedTagIds.contains(tagId)) {
      final updatedTags = [...widget.selectedTagIds, tagId];
      widget.onTagsChanged(updatedTags);
    }
  }

  void _removeTag(String tagId) {
    final updatedTags =
        widget.selectedTagIds.where((id) => id != tagId).toList();
    widget.onTagsChanged(updatedTags);
  }

  Future<void> _createNewTag(String tagName) async {
    if (tagName.isEmpty) return;

    if (widget.onCreateTag == null) return;

    try {
      final newTag = await widget.onCreateTag!(tagName);

      setState(() {
        _searchController.clear();
        _filteredTags = _getFilteredTags();
        _showCreateOption = false;
      });

      // Auto-select the new tag
      _addTag(newTag.id);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10nRead.failedToCreateTag(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
