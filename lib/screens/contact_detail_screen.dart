import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/contact.dart';
import '../providers/contacts_provider.dart';
import '../l10n/app_strings.dart';
import 'add_contact_screen.dart';

class ContactDetailScreen extends StatelessWidget {
  final Contact contact;

  const ContactDetailScreen({
    super.key,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ContactsProvider>(
      builder: (context, provider, child) {
        final c = provider.getContactById(contact.id) ?? contact;
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: CustomScrollView(
            slivers: [
              _buildSliverAppBar(context, c),
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                      child: _buildContactInfo(context, c),
                    ),
                    const SizedBox(height: 12),
                    if (c.socialLinks.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: _buildSocialSection(context, c),
                      ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: _buildContactDetails(context, c),
                    ),
                    const SizedBox(height: 20),
                    _buildTagsSection(context, c),
                    const SizedBox(height: 20),
                    _buildNotesSection(context, c),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSliverAppBar(BuildContext context, Contact c) {
    final s = context.l10n;

    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      iconTheme: IconThemeData(
        color: Theme.of(context).appBarTheme.foregroundColor,
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 24),
                _buildLargeAvatar(context, c),
                const SizedBox(height: 16),
                Text(
                  c.fullName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).appBarTheme.foregroundColor,
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                if (c.company?.isNotEmpty == true)
                  Text(
                    c.company!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context)
                              .appBarTheme
                              .foregroundColor
                              ?.withValues(alpha: 0.8),
                        ),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        Consumer<ContactsProvider>(
          builder: (context, provider, child) {
            final current = provider.getContactById(c.id) ?? c;
            final isFav = current.isFavorite;
            return AnimatedScale(
              scale: isFav ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.elasticOut,
              child: IconButton(
                onPressed: () {
                  HapticFeedback.selectionClick();
                  provider.toggleFavorite(c.id);
                  final msg =
                      isFav ? s.removedFromFavorites : s.addedToFavorites;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(msg),
                      duration: const Duration(milliseconds: 800),
                    ),
                  );
                },
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    key: ValueKey(isFav),
                    color: isFav
                        ? Colors.red
                        : Theme.of(context).appBarTheme.foregroundColor,
                  ),
                ),
                tooltip: isFav ? s.removeFromFavorites : s.addToFavorites,
              ),
            );
          },
        ),
        PopupMenuButton<String>(
          onSelected: (value) => _handleMenuAction(context, value),
          icon: Icon(
            Icons.more_vert,
            color: Theme.of(context).appBarTheme.foregroundColor,
          ),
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
              value: 'share',
              child: ListTile(
                leading: const Icon(Icons.share),
                title: Text(s.share),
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
      ],
    );
  }

  Widget _buildLargeAvatar(BuildContext context, Contact c) {
    final bg = Theme.of(context).primaryColor.withValues(alpha: 0.1);
    return CircleAvatar(
      radius: 50,
      backgroundColor: bg,
      child: (c.emoji != null && c.emoji!.isNotEmpty)
          ? Text(
              c.emoji!,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 44,
                  ),
            )
          : c.profileImagePath?.isNotEmpty == true
              ? ClipOval(
                  child: Image.asset(
                    c.profileImagePath!,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildInitialsAvatar(context, 50);
                    },
                  ),
                )
              : _buildInitialsAvatar(context, 50),
    );
  }

  Widget _buildInitialsAvatar(BuildContext context, double radius) {
    return Text(
      contact.initials,
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  Widget _buildContactInfo(BuildContext context, Contact c) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.contactInformation,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            if (c.phone?.isNotEmpty == true)
              _buildInfoTile(
                icon: Icons.phone,
                title: context.l10n.phone,
                value: c.phone!,
                onTap: () => _launchPhone(context, c.phone!),
              ),
            if (c.email?.isNotEmpty == true)
              _buildInfoTile(
                icon: Icons.email,
                title: context.l10n.email,
                value: c.email!,
                onTap: () => _launchEmail(context, c.email!),
              ),
            if (c.address?.isNotEmpty == true)
              _buildInfoTile(
                icon: Icons.location_on,
                title: context.l10n.address,
                value: c.address!,
                onTap: () => _launchMaps(context, c.address!),
              ),
            if (c.website?.isNotEmpty == true)
              _buildInfoTile(
                icon: Icons.language,
                title: context.l10n.website,
                value: c.website!,
                onTap: () => _launchWebsite(context, c.website!),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactDetails(BuildContext context, Contact c) {
    final provider = Provider.of<ContactsProvider>(context, listen: false);
    final category =
        c.categoryId != null ? provider.getCategoryById(c.categoryId!) : null;
    final categoryName = category == null
        ? null
        : context.l10n.displayCategoryName(category.id, category.name);

    final details = <String, String?>{
      context.l10n.company: c.company,
      context.l10n.jobTitle: c.jobTitle,
      context.l10n.category: categoryName,
    };

    final nonEmptyDetails = details.entries
        .where((entry) => entry.value?.isNotEmpty == true)
        .toList();

    if (nonEmptyDetails.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.additionalInformation,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
            ),
            const SizedBox(height: 20),
            ...nonEmptyDetails.map((entry) => _buildDetailRow(
                  context,
                  entry.key,
                  entry.value!,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialSection(BuildContext context, Contact c) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.socialMedia,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
            ),
            const SizedBox(height: 20),
            ...c.socialLinks.entries.map((e) {
              final display = _formatSocialValue(e.value);
              return _buildInfoTile(
                icon: Icons.link,
                title: e.key,
                value: display,
                onTap: _buildSocialTap(context, e.value),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _formatSocialValue(String v) {
    final trimmed = v.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      try {
        final uri = Uri.parse(trimmed);
        final host = uri.host.isNotEmpty ? uri.host : trimmed;
        return host + (uri.path.isNotEmpty ? uri.path : '');
      } catch (_) {}
    }
    return trimmed;
  }

  VoidCallback? _buildSocialTap(BuildContext context, String v) {
    final trimmed = v.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return () => _launchWebsite(context, trimmed);
    }
    return () {
      Clipboard.setData(ClipboardData(text: trimmed));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10nRead.copiedToClipboard)),
      );
    };
  }

  Widget _buildTagsSection(BuildContext context, Contact c) {
    return Consumer<ContactsProvider>(
      builder: (context, provider, child) {
        final tags = provider.getTagsForContact(c);
        if (tags.isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.tags,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: tags
                        .map((tag) => Chip(
                              label: Text(
                                tag.name,
                                style: TextStyle(
                                  color: tag.color,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              backgroundColor: tag.color.withValues(alpha: 0.1),
                              side: BorderSide(
                                color: tag.color.withValues(alpha: 0.3),
                                width: 1.2,
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNotesSection(BuildContext context, Contact c) {
    if (c.notes?.isEmpty != false) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.notes,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                c.notes!,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 16,
                      height: 1.5,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return Builder(
      builder: (context) {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        final iconColor = onTap != null
            ? (isDarkMode ? Colors.blue[300] : Colors.blue[700])
            : (isDarkMode ? Colors.grey[400] : Colors.grey[600]);
        final textColor = onTap != null
            ? (isDarkMode ? Colors.blue[300] : Colors.blue[700])
            : (isDarkMode ? Colors.white70 : Colors.black87);
        final containerColor = onTap != null
            ? (isDarkMode
                ? Colors.blue.withValues(alpha: 0.1)
                : Colors.blue.withValues(alpha: 0.05))
            : Colors.transparent;
        final borderColor = onTap != null
            ? (isDarkMode
                ? Colors.blue.withValues(alpha: 0.3)
                : Colors.blue.withValues(alpha: 0.2))
            : null;
        final iconBackgroundColor = onTap != null
            ? (isDarkMode
                ? Colors.blue.withValues(alpha: 0.2)
                : Colors.blue.withValues(alpha: 0.1))
            : (isDarkMode ? Colors.grey[800] : Colors.grey[100]);

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: containerColor,
                borderRadius: BorderRadius.circular(10),
                border: borderColor != null
                    ? Border.all(
                        color: borderColor,
                        width: 1,
                      )
                    : null,
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: iconBackgroundColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      icon,
                      color: iconColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 12,
                            color: isDarkMode
                                ? Colors.grey[400]
                                : Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          value,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                            decoration:
                                onTap != null ? TextDecoration.underline : null,
                            decorationColor: textColor,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (onTap != null)
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: iconColor,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.7),
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuAction(BuildContext context, String action) {
    final provider = Provider.of<ContactsProvider>(context, listen: false);
    final c = provider.getContactById(contact.id) ?? contact;

    switch (action) {
      case 'edit':
        _navigateToEdit(context, c);
        break;
      case 'share':
        _shareContact(context, c);
        break;
      case 'delete':
        _showDeleteConfirmation(context);
        break;
    }
  }

  void _navigateToEdit(BuildContext context, Contact c) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AddContactScreen(contact: c),
      ),
    );
  }

  Future<void> _shareContact(BuildContext context, Contact c) async {
    final s = context.l10nRead;
    final text = formatShareText(c, s);

    try {
      await SharePlus.instance.share(
        ShareParams(
          text: text,
          title: s.share,
          subject: c.fullName.isNotEmpty ? c.fullName : s.contactInformation,
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      await Clipboard.setData(ClipboardData(text: text));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(s.contactCopiedToClipboard),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  static String formatShareText(Contact contact, [AppStrings? strings]) {
    final lines = <String>[];

    void addLine(String? value) {
      final trimmed = value?.trim();
      if (trimmed != null && trimmed.isNotEmpty) {
        lines.add(trimmed);
      }
    }

    addLine(contact.fullName);
    addLine(contact.phone);
    addLine(contact.email);
    addLine(contact.company);
    addLine(contact.jobTitle);
    addLine(contact.website);
    addLine(contact.address);

    final notes = contact.notes?.trim();
    if (notes != null && notes.isNotEmpty) {
      if (lines.isNotEmpty) lines.add('');
      lines.add('${strings?.notes ?? 'Notes'}:');
      lines.add(notes);
    }

    final socialLinks = contact.socialLinks.entries
        .where((entry) => entry.value.trim().isNotEmpty)
        .toList();
    if (socialLinks.isNotEmpty) {
      if (lines.isNotEmpty) lines.add('');
      lines.add('${strings?.socialMedia ?? 'Social'}:');
      for (final entry in socialLinks) {
        lines.add('${entry.key}: ${entry.value.trim()}');
      }
    }

    return lines.join('\n');
  }

  void _showDeleteConfirmation(BuildContext context) {
    final s = context.l10nRead;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(s.deleteContact),
          content: Text(s.confirmDeleteContact(contact.fullName)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(s.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Go back to previous screen
                final provider =
                    Provider.of<ContactsProvider>(context, listen: false);
                provider.deleteContact(contact.id);
              },
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              child: Text(s.delete),
            ),
          ],
        );
      },
    );
  }

  Future<void> _launchPhone(BuildContext context, String phone) async {
    final sanitized = phone.replaceAll(RegExp(r'[^\d+]'), '');
    await _launchExternal(
      context,
      Uri(scheme: 'tel', path: sanitized.isNotEmpty ? sanitized : phone),
      fallbackCopyText: phone,
      errorMessage: 'Could not open phone app',
    );
  }

  Future<void> _launchEmail(BuildContext context, String email) async {
    await _launchExternal(
      context,
      Uri(scheme: 'mailto', path: email.trim()),
      fallbackCopyText: email,
      errorMessage: 'Could not open email app',
    );
  }

  Future<void> _launchWebsite(BuildContext context, String website) async {
    String formattedUrl = website;
    if (!website.startsWith('http://') && !website.startsWith('https://')) {
      formattedUrl = 'https://$website';
    }
    await _launchExternal(
      context,
      Uri.parse(formattedUrl),
      fallbackCopyText: website,
      errorMessage: 'Could not open website',
    );
  }

  Future<void> _launchMaps(BuildContext context, String address) async {
    final uri = Uri.https(
      'www.google.com',
      '/maps/search/',
      {'api': '1', 'query': address},
    );
    await _launchExternal(
      context,
      uri,
      fallbackCopyText: address,
      errorMessage: 'Could not open maps app',
    );
  }

  Future<void> _launchExternal(
    BuildContext context,
    Uri uri, {
    required String fallbackCopyText,
    required String errorMessage,
  }) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) return;
    } catch (_) {}

    await Clipboard.setData(ClipboardData(text: fallbackCopyText));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$errorMessage. Copied to clipboard.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
