import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../models/contact.dart';

class ContactListItem extends StatelessWidget {
  final Contact contact;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onDelete;

  const ContactListItem({
    super.key,
    required this.contact,
    this.onTap,
    this.onFavoriteToggle,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key('${contact.id}_list'),
      background: _buildSwipeBackground(
        context,
        alignment: Alignment.centerLeft,
        color: Colors.green,
        icon: contact.isFavorite ? Icons.favorite_border : Icons.favorite,
        label: contact.isFavorite
            ? context.l10n.unfavorite
            : context.l10n.favorite,
      ),
      secondaryBackground: _buildSwipeBackground(
        context,
        alignment: Alignment.centerRight,
        color: Colors.red,
        icon: Icons.delete,
        label: context.l10n.delete,
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          // Favorite/Unfavorite action
          onFavoriteToggle?.call();
          return false; // Don't dismiss the card
        } else if (direction == DismissDirection.endToStart) {
          // Delete action - show confirmation
          return await _showDeleteConfirmation(context);
        }
        return false;
      },
      onDismissed: (direction) {
        if (direction == DismissDirection.endToStart) {
          onDelete?.call();
        }
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.1),
              width: 0.5,
            ),
          ),
        ),
        child: ListTile(
          onTap: onTap,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: _buildAvatar(context),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  contact.fullName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (contact.isFavorite)
                Icon(
                  Icons.favorite,
                  size: 16,
                  color: Colors.red,
                ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (contact.email?.isNotEmpty == true)
                Text(
                  contact.email!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.7),
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              if (contact.phone?.isNotEmpty == true)
                Text(
                  contact.phone!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.7),
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              if (contact.company?.isNotEmpty == true)
                Text(
                  contact.company!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.5),
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              if (contact.jobTitle?.isNotEmpty == true)
                Text(
                  contact.jobTitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.6),
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
          trailing: Icon(
            Icons.chevron_right,
            color:
                Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context) {
    final bg = Theme.of(context).primaryColor.withValues(alpha: 0.1);
    return CircleAvatar(
      radius: 20,
      backgroundColor: bg,
      child: (contact.emoji != null && contact.emoji!.isNotEmpty)
          ? Text(
              contact.emoji!,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
            )
          : contact.profileImagePath?.isNotEmpty == true
              ? ClipOval(
                  child: Image.asset(
                    contact.profileImagePath!,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildInitialsAvatar(context);
                    },
                  ),
                )
              : _buildInitialsAvatar(context),
    );
  }

  Widget _buildInitialsAvatar(BuildContext context) {
    return Text(
      contact.initials,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
    );
  }

  Widget _buildSwipeBackground(
    BuildContext context, {
    required Alignment alignment,
    required Color color,
    required IconData icon,
    required String label,
  }) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: color,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _showDeleteConfirmation(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(context.l10nRead.deleteContact),
              content:
                  Text(context.l10nRead.confirmDeleteContact(contact.fullName)),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(context.l10nRead.cancel),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  child: Text(context.l10nRead.delete),
                ),
              ],
            );
          },
        ) ??
        false;
  }
}
