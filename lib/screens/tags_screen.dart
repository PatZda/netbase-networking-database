import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tag.dart';
import '../providers/contacts_provider.dart';
import '../l10n/app_strings.dart';
import '../utils/color_utils.dart';
import '../widgets/tag_form_dialog.dart';

class TagsScreen extends StatefulWidget {
  const TagsScreen({super.key});

  @override
  State<TagsScreen> createState() => _TagsScreenState();
}

class _TagsScreenState extends State<TagsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.l10n;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(s.tags),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showCreateTagDialog(),
            icon: Icon(
              Icons.add,
              color: Theme.of(context).appBarTheme.foregroundColor,
            ),
            tooltip: s.createTag,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: s.searchTags,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                        icon: const Icon(Icons.clear),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
            ),
          ),

          // Tags list
          Expanded(
            child: Consumer<ContactsProvider>(
              builder: (context, provider, child) {
                final filteredTags = provider.tags.where((tag) {
                  if (_searchQuery.isEmpty) return true;
                  return tag.name.toLowerCase().contains(_searchQuery);
                }).toList();

                if (filteredTags.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _searchQuery.isEmpty
                              ? Icons.label_outline
                              : Icons.search_off,
                          size: 64,
                          color: Theme.of(context).hintColor,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchQuery.isEmpty ? s.noTagsYet : s.noTagsFound,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Theme.of(context).hintColor,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _searchQuery.isEmpty
                              ? s.createFirstTag
                              : s.tryDifferentSearch,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context).hintColor,
                                  ),
                          textAlign: TextAlign.center,
                        ),
                        if (_searchQuery.isEmpty) ...[
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: () => _showCreateTagDialog(),
                            icon: Icon(
                              Icons.add,
                              color: getContrastColor(
                                  Theme.of(context).primaryColor),
                            ),
                            label: Text(
                              s.createTag,
                              style: TextStyle(
                                color: getContrastColor(
                                    Theme.of(context).primaryColor),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              foregroundColor: getContrastColor(
                                  Theme.of(context).primaryColor),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredTags.length,
                  itemBuilder: (context, index) {
                    final tag = filteredTags[index];
                    return _buildTagCard(tag, provider);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagCard(Tag tag, ContactsProvider provider) {
    final s = context.l10n;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: tag.color,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.label,
            color: getContrastColor(tag.color),
            size: 20,
          ),
        ),
        title: Text(
          tag.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              context.l10n.tagContactCount(tag.contactCount),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).hintColor,
                  ),
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            switch (value) {
              case 'edit':
                _showEditTagDialog(tag);
                break;
              case 'delete':
                _showDeleteConfirmation(tag, provider);
                break;
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'edit',
              child: ListTile(
                leading: const Icon(Icons.edit),
                title: Text(s.edit),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title:
                    Text(s.delete, style: const TextStyle(color: Colors.red)),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
        // Podgląd taga usunięty – brak akcji po tapnięciu
      ),
    );
  }

  void _showCreateTagDialog() {
    final s = context.l10nRead;

    showDialog(
      context: context,
      builder: (context) => TagFormDialog(
        onSave: (name, color) async {
          final provider =
              Provider.of<ContactsProvider>(context, listen: false);

          final tag = Tag(
            name: name,
            color: color,
          );

          final messenger = ScaffoldMessenger.of(context);
          try {
            await provider.addTag(tag);
            if (mounted) {
              messenger.showSnackBar(
                SnackBar(
                  content: Text(s.tagCreated(name)),
                  backgroundColor: Colors.green,
                ),
              );
            }
          } catch (e) {
            if (mounted) {
              messenger.showSnackBar(
                SnackBar(
                  content: Text(s.failedToCreateTag(e.toString())),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        },
      ),
    );
  }

  void _showEditTagDialog(Tag tag) {
    final s = context.l10nRead;

    showDialog(
      context: context,
      builder: (context) => TagFormDialog(
        tag: tag,
        onSave: (name, color) async {
          final provider =
              Provider.of<ContactsProvider>(context, listen: false);

          final updatedTag = tag.copyWith(
            name: name,
            color: color,
            updatedAt: DateTime.now(),
          );

          final messenger = ScaffoldMessenger.of(context);
          try {
            await provider.updateTag(updatedTag);
            if (mounted) {
              messenger.showSnackBar(
                SnackBar(
                  content: Text(s.tagUpdated(name)),
                  backgroundColor: Colors.green,
                ),
              );
            }
          } catch (e) {
            if (mounted) {
              messenger.showSnackBar(
                SnackBar(
                  content: Text(s.failedToUpdateTag(e.toString())),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        },
      ),
    );
  }

  void _showDeleteConfirmation(Tag tag, ContactsProvider provider) {
    final s = context.l10nRead;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.deleteTag),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.confirmDeleteTag(tag.name)),
            const SizedBox(height: 8),
            if (tag.contactCount > 0)
              Text(
                s.tagUsedByContacts(tag.contactCount),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontSize: 12,
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(s.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();

              final messenger = ScaffoldMessenger.of(context);
              try {
                await provider.deleteTag(tag.id);
                if (mounted) {
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(s.tagDeleted(tag.name)),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              } catch (e) {
                if (mounted) {
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(s.failedToDeleteTag(e.toString())),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(s.delete),
          ),
        ],
      ),
    );
  }
}
