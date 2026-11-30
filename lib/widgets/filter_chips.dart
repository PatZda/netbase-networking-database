import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contacts_provider.dart';
import '../models/category.dart';
import '../models/tag.dart';
import '../l10n/app_strings.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ContactsProvider>(
      builder: (context, provider, child) {
        final categories = provider.categories;
        final tags = provider.tags;

        if (categories.isEmpty && tags.isEmpty) {
          return const SizedBox.shrink();
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              // Category chips
              if (categories.isNotEmpty) ...[
                _buildSectionLabel(context, context.l10n.categories),
                const SizedBox(width: 8),
                ...categories.map((category) =>
                    _buildCategoryChip(context, category, provider)),
                const SizedBox(width: 16),
              ],
              // Tag chips
              if (tags.isNotEmpty) ...[
                _buildSectionLabel(context, context.l10n.tags),
                const SizedBox(width: 8),
                ...tags.map((tag) => _buildTagChip(context, tag, provider)),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionLabel(BuildContext context, String label) {
    return Text(
      label,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color:
                Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
            fontWeight: FontWeight.w500,
          ),
    );
  }

  Widget _buildCategoryChip(
      BuildContext context, Category category, ContactsProvider provider) {
    final isSelected = provider.selectedCategoryId == category.id;

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              category.icon,
              size: 16,
              color: isSelected
                  ? Theme.of(context).colorScheme.onPrimary
                  : category.color,
            ),
            const SizedBox(width: 4),
            Text(
              context.l10n.displayCategoryName(category.id, category.name),
              style: TextStyle(
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.onSurface,
                fontSize: 12,
              ),
            ),
          ],
        ),
        selected: isSelected,
        onSelected: (selected) {
          provider.setCategoryFilter(selected ? category.id : null);
        },
        backgroundColor: category.color.withValues(alpha: 0.1),
        selectedColor: category.color,
        checkmarkColor: Theme.of(context).colorScheme.onPrimary,
        side: BorderSide(
          color: category.color.withValues(alpha: isSelected ? 1.0 : 0.3),
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _buildTagChip(
      BuildContext context, Tag tag, ContactsProvider provider) {
    final isSelected = provider.selectedTagId == tag.id;

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        label: Text(
          tag.name,
          style: TextStyle(
            color: isSelected
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSurface,
            fontSize: 12,
          ),
        ),
        selected: isSelected,
        onSelected: (selected) {
          provider.setTagFilter(selected ? tag.id : null);
        },
        backgroundColor: tag.color.withValues(alpha: 0.1),
        selectedColor: tag.color,
        checkmarkColor: Theme.of(context).colorScheme.onPrimary,
        side: BorderSide(
          color: tag.color.withValues(alpha: isSelected ? 1.0 : 0.3),
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
