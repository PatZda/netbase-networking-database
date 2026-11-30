import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_config.dart';
import '../providers/theme_provider.dart';
import '../providers/contacts_provider.dart';
import '../providers/xlsx_style_provider.dart';
import '../providers/premium_provider.dart';
import '../l10n/app_language_provider.dart';
import '../l10n/app_strings.dart';
import 'xlsx_style_screen.dart';
import 'premium_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.l10n;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(s.settings),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Appearance Section
            _buildSection(
              context,
              title: s.appearance,
              children: [
                Consumer<ThemeProvider>(
                  builder: (context, themeProvider, child) {
                    return ListTile(
                      leading: Icon(
                        themeProvider.isDarkMode
                            ? Icons.dark_mode
                            : Icons.light_mode,
                      ),
                      title: Text(s.darkMode),
                      subtitle: Text(
                        themeProvider.isDarkMode ? s.enabled : s.disabled,
                      ),
                      trailing: Switch(
                        value: themeProvider.isDarkMode,
                        onChanged: (value) {
                          themeProvider.toggleTheme();
                        },
                      ),
                    );
                  },
                ),
                Consumer<AppLanguageProvider>(
                  builder: (context, languageProvider, child) {
                    return ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(s.language),
                      subtitle: Text(
                        languageProvider.followsSystem
                            ? s.systemDefault
                            : languageProvider.languageOverride?.label ??
                                s.systemDefault,
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _showLanguageDialog(context),
                    );
                  },
                ),
                Consumer<PremiumProvider>(
                  builder: (context, premiumProvider, child) {
                    return ListTile(
                      leading: const Icon(Icons.palette),
                      title: Text(s.xlsxExportStyle),
                      subtitle: AppConfig.isCommunity ? null : Text(
                        premiumProvider.isPremium
                            ? s.premiumAppearance
                            : s.freeStandardXlsxOnly,
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const XlsxStyleScreen(),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),

            if (!AppConfig.isCommunity) Consumer<PremiumProvider>(
              builder: (context, premiumProvider, child) {
                if (premiumProvider.isPremium) {
                  return _buildSection(
                    context,
                    title: s.premium,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.workspace_premium),
                        title: Text(s.premiumActive),
                        subtitle: Text(s.premiumDescription),
                      ),
                    ],
                  );
                }

                return _buildSection(
                  context,
                  title: s.premium,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.workspace_premium),
                      title: Text(s.upgradeToPremium),
                      subtitle: Text(s.premiumLaunchOffer),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => PremiumScreen.open(context),
                    ),
                  ],
                );
              },
            ),

            // Google Drive Section
            if (!AppConfig.isCommunity) Consumer2<ContactsProvider, PremiumProvider>(
              builder: (context, contactsProvider, premiumProvider, child) {
                return _buildSection(
                  context,
                  title: s.googleDrive,
                  children: _buildGoogleDriveTiles(
                    context,
                    contactsProvider,
                    premiumProvider,
                  ),
                );
              },
            ),

            // Data Management Section
            _buildSection(
              context,
              title: s.dataManagement,
              children: [
                ListTile(
                  leading: const Icon(Icons.file_download),
                  title: Text(s.exportContacts),
                  subtitle: Text(s.saveXlsxToLocalNetBaseFolder),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _exportContacts(context),
                ),
                ListTile(
                  leading: const Icon(Icons.file_upload),
                  title: Text(s.importContacts),
                  subtitle: Text(s.importLatestXlsxFromNetBaseFolder),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _importContacts(context),
                ),
              ],
            ),

            // Statistics Section
            Consumer<ContactsProvider>(
              builder: (context, provider, child) {
                return _buildSection(
                  context,
                  title: s.statistics,
                  children: [
                    _buildStatTile(
                      context,
                      icon: Icons.people,
                      title: s.totalContacts,
                      value: provider.contacts.length.toString(),
                    ),
                    _buildStatTile(
                      context,
                      icon: Icons.favorite,
                      title: s.favoriteContacts,
                      value: provider.contacts
                          .where((c) => c.isFavorite)
                          .length
                          .toString(),
                    ),
                    _buildStatTile(
                      context,
                      icon: Icons.label,
                      title: s.totalTags,
                      value: provider.tags.length.toString(),
                    ),
                  ],
                );
              },
            ),

            // About Section
            _buildSection(
              context,
              title: s.about,
              children: [
                ListTile(
                  leading: const Icon(Icons.info),
                  title: Text(s.appVersion),
                  subtitle: const Text('1.0.0'),
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip),
                  title: Text(s.privacyPolicy),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _openExternalUrl(
                    context,
                    AppConfig.privacyPolicyUrl,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.description),
                  title: Text(s.termsOfService),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _openExternalUrl(
                    context,
                    AppConfig.termsOfServiceUrl,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.public),
                  title: Text(s.website),
                  subtitle: const Text('netbase-prod.firebaseapp.com'),
                  trailing: const Icon(Icons.open_in_new),
                  onTap: () => _openExternalUrl(
                    context,
                    AppConfig.homepageUrl,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.help),
                  title: Text(s.helpAndSupport),
                  subtitle: const Text(AppConfig.supportEmail),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _contactSupport(context),
                ),
              ],
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final s = context.l10nRead;
    final languageProvider =
        Provider.of<AppLanguageProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 420),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                child: Text(
                  s.language,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              _buildLanguageOption(
                context,
                title: s.systemDefault,
                subtitle: s.followsDeviceLanguage,
                selected: languageProvider.followsSystem,
                onTap: () {
                  languageProvider.useSystemLanguage();
                  Navigator.of(sheetContext).pop();
                },
              ),
              const Divider(height: 12),
              ...AppLanguage.values.map((language) {
                return _buildLanguageOption(
                  context,
                  title: language.label,
                  subtitle: language.englishLabel,
                  selected: languageProvider.languageOverride == language,
                  onTap: () {
                    languageProvider.setLanguage(language);
                    Navigator.of(sheetContext).pop();
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      dense: true,
      visualDensity: VisualDensity.compact,
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: selected
          ? Icon(Icons.check, color: Theme.of(context).primaryColor)
          : null,
      onTap: onTap,
    );
  }

  List<Widget> _buildGoogleDriveTiles(
    BuildContext context,
    ContactsProvider contactsProvider,
    PremiumProvider premiumProvider,
  ) {
    final s = context.l10n;

    if (!premiumProvider.isPremium) {
      return [
        ListTile(
          leading: const Icon(Icons.lock_outline),
          title: Text(s.googleDrive),
          subtitle: Text(s.googleDrivePremiumMessage),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => PremiumScreen.open(
            context,
            message: s.googleDrivePremiumMessage,
          ),
        ),
      ];
    }

    if (!contactsProvider.isGoogleSignedIn) {
      return [
        ListTile(
          leading: const Icon(Icons.cloud_sync),
          title: Text(s.connectGoogleDrive),
          subtitle: Text(s.createBackupAndEnableAutoBackup),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _connectGoogleDrive(context),
        ),
        if (contactsProvider.backupError != null)
          ListTile(
            leading: const Icon(Icons.error_outline, color: Colors.red),
            title: Text(s.googleDriveError),
            subtitle: Text(contactsProvider.backupError!),
          ),
      ];
    }

    return [
      ListTile(
        leading: const Icon(Icons.check_circle, color: Colors.green),
        title: Text(s.googleDriveConnected),
        subtitle: Text(
          contactsProvider.googleUserEmail ?? s.connectedAccount,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      SwitchListTile(
        secondary: const Icon(Icons.sync),
        title: Text(s.autoBackup),
        subtitle: Text(_googleDriveStatusText(contactsProvider)),
        value: contactsProvider.isAutoBackupEnabled,
        onChanged: (value) => _toggleAutoBackup(context, value),
      ),
      ListTile(
        leading: const Icon(Icons.cloud_upload),
        title: Text(s.backupNow),
        subtitle: Text(s.saveCurrentXlsxToGoogleDrive),
        trailing: contactsProvider.isBackupInProgress
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.chevron_right),
        onTap: contactsProvider.isBackupInProgress
            ? null
            : () => _backupNow(context),
      ),
      ListTile(
        leading: const Icon(Icons.cloud_download),
        title: Text(s.restoreFromGoogleDrive),
        subtitle: Text(s.importNewestXlsxFromGoogleDrive),
        trailing: contactsProvider.isRestoreInProgress
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.chevron_right),
        onTap: contactsProvider.isRestoreInProgress
            ? null
            : () => _showRestoreDialog(context),
      ),
      ListTile(
        leading: const Icon(Icons.logout),
        title: Text(s.disconnectGoogleDrive),
        subtitle: Text(s.turnsOffAutoBackup),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _showSignOutDialog(context),
      ),
      if (contactsProvider.backupError != null)
        ListTile(
          leading: const Icon(Icons.error_outline, color: Colors.orange),
          title: Text(s.lastDriveWarning),
          subtitle: Text(contactsProvider.backupError!),
        ),
    ];
  }

  String _googleDriveStatusText(ContactsProvider provider) {
    if (provider.isAutoBackupRunning || provider.isBackupInProgress) {
      return 'Backing up now...';
    }
    if (provider.isAutoBackupPending) {
      return 'Backup scheduled after recent changes';
    }
    if (!provider.isAutoBackupEnabled) {
      return 'Off';
    }
    return 'On • ${_formatLastBackup(provider.lastBackupTime)}';
  }

  String _formatLastBackup(DateTime? value) {
    if (value == null) return 'no backup yet';
    final local = value.toLocal();
    final now = DateTime.now();
    final sameDay = local.year == now.year &&
        local.month == now.month &&
        local.day == now.day;
    final yesterday = now.subtract(const Duration(days: 1));
    final wasYesterday = local.year == yesterday.year &&
        local.month == yesterday.month &&
        local.day == yesterday.day;
    final time = DateFormat('HH:mm').format(local);
    if (sameDay) return 'last backup today at $time';
    if (wasYesterday) return 'last backup yesterday at $time';
    return 'last backup ${DateFormat('dd.MM.yyyy HH:mm').format(local)}';
  }

  Widget _buildStatTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ),
    );
  }

  Future<void> _connectGoogleDrive(BuildContext context) async {
    final provider = Provider.of<ContactsProvider>(context, listen: false);
    try {
      await provider.signInToGoogle();
      if (!provider.isGoogleSignedIn) {
        throw Exception(provider.backupError ?? 'Google sign-in failed');
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Google Drive connected. Auto Backup enabled.'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Google Drive connection failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _toggleAutoBackup(BuildContext context, bool enabled) async {
    final provider = Provider.of<ContactsProvider>(context, listen: false);
    try {
      await provider.setAutoBackupEnabled(enabled);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(enabled ? 'Auto Backup enabled' : 'Auto Backup disabled'),
            backgroundColor: enabled ? Colors.green : Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Auto Backup change failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _backupNow(BuildContext context) async {
    final provider = Provider.of<ContactsProvider>(context, listen: false);
    if (!provider.isGoogleSignedIn) {
      await _connectGoogleDrive(context);
      return;
    }

    try {
      await provider.backupToGoogleDrive();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Backup completed successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Backup failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showRestoreDialog(BuildContext context) {
    final provider = Provider.of<ContactsProvider>(context, listen: false);

    if (!provider.isGoogleSignedIn) {
      _showSignInRequiredDialog(context, 'restore');
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Restore from Backup'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'This will find the newest XLSX file on Google Drive and restore contacts from it. Existing contacts will be merged with restored data.',
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.info, color: Colors.blue, size: 16),
                SizedBox(width: 8),
                Text('Duplicate contacts will be updated'),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Close the confirmation dialog immediately
              Navigator.of(dialogContext).pop();
              // Start the async restore with its own loading overlay
              _performRestore(context);
            },
            child: const Text('Restore'),
          ),
        ],
      ),
    );
  }

  Future<void> _performRestore(BuildContext context) async {
    final provider = Provider.of<ContactsProvider>(context, listen: false);
    final navigator = Navigator.of(context);

    // Show a non-dismissable loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).primaryColor),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text('Restoring from Google Drive...'),
              ),
            ],
          ),
        ),
      ),
    );

    try {
      final result = await provider.restoreFromGoogleDrive();

      // Close loading dialog
      navigator.pop();

      if (context.mounted) {
        _showRestoreResultDialog(context, result);
      }
    } catch (e) {
      // Close loading dialog
      navigator.pop();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Restore failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _exportContacts(BuildContext context) {
    final s = context.l10nRead;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.exportContacts),
        content: Text(s.exportContactsDialog),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(s.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
            ),
            onPressed: () {
              Navigator.of(context).pop();
              _performExport(context, 'xlsx');
            },
            child: Text(s.export),
          ),
        ],
      ),
    );
  }

  void _importContacts(BuildContext context) {
    final s = context.l10nRead;

    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(s.importContacts),
              content: Text(s.importContactsDialog),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(s.cancel),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _performImport(context, useLatestLocalFile: false);
                  },
                  child: Text(s.chooseFile),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    _performImport(context, useLatestLocalFile: true);
                  },
                  child: Text(s.importLatest),
                ),
              ],
            ));
  }

  Future<void> _performExport(BuildContext context, String format) async {
    final s = context.l10nRead;
    // Store the navigator state before any async operations
    final navigator = Navigator.of(context);

    try {
      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).primaryColor),
              ),
              const SizedBox(width: 16),
              Text(s.exportingContacts),
            ],
          ),
        ),
      );

      final provider = Provider.of<ContactsProvider>(context, listen: false);
      final styleProvider =
          Provider.of<XlsxStyleProvider>(context, listen: false);
      final premiumProvider =
          Provider.of<PremiumProvider>(context, listen: false);
      String? filePath;

      filePath = await provider.exportContactsToXLSX(
        styleConfig: styleProvider.effectiveConfig(
          isPremium: premiumProvider.isPremium,
        ),
      );

      // Close loading dialog - always close it
      navigator.pop();

      if (filePath != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(s.contactsExportedTo(filePath)),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } catch (e) {
      // Close loading dialog - always close it even on error
      navigator.pop();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(s.exportFailed(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _performImport(
    BuildContext context, {
    required bool useLatestLocalFile,
  }) async {
    final s = context.l10nRead;
    // Store the navigator state before any async operations
    final navigator = Navigator.of(context);

    try {
      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).primaryColor),
              ),
              const SizedBox(width: 16),
              Text(s.importingContacts),
            ],
          ),
        ),
      );

      final provider = Provider.of<ContactsProvider>(context, listen: false);
      final result = useLatestLocalFile
          ? await provider.importLatestLocalXLSX()
          : await provider.importContactsFromXLSX();

      // Close loading dialog - always close it
      navigator.pop();

      if (context.mounted) {
        // Show import results
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(s.importResults),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.totalContactsProcessed(result.totalRows)),
                Text(s.successfullyImported(result.successCount)),
                if (result.hasErrors) ...[
                  Text(s.errors(result.errorCount)),
                  const SizedBox(height: 8),
                  Text(s.errorDetails,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  ...result.errors.take(5).map((error) =>
                      Text('• $error', style: const TextStyle(fontSize: 12))),
                  if (result.errors.length > 5)
                    Text(s.andMoreErrors(result.errors.length - 5)),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(s.ok),
              ),
            ],
          ),
        );

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(s.importCompleted(result.successCount, result.totalRows)),
            backgroundColor: result.hasErrors ? Colors.orange : Colors.green,
          ),
        );
      }
    } catch (e) {
      // Close loading dialog - always close it even on error
      navigator.pop();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(s.importFailed(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _openExternalUrl(BuildContext context, String url) async {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the link.')),
      );
    }
  }

  Future<void> _contactSupport(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: AppConfig.supportEmail,
      queryParameters: const {'subject': 'NetBase support'},
    );
    final opened = await launchUrl(uri);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email us at ${AppConfig.supportEmail}'),
        ),
      );
    }
  }

  void _showSignInRequiredDialog(BuildContext context, String action) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Google Sign In Required'),
        content: Text(
          'You need to sign in with your Google account to $action your contacts.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final provider =
                  Provider.of<ContactsProvider>(context, listen: false);
              try {
                await provider.signInToGoogle();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Successfully signed in to Google Drive'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  // Show the original dialog again
                  if (action == 'restore') {
                    _showRestoreDialog(context);
                  } else {
                    await _backupNow(context);
                  }
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Sign in failed: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: const Text('Sign In'),
          ),
        ],
      ),
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out from Google'),
        content: const Text(
          'This will disconnect your Google Drive account. '
          'You can sign in again anytime to access backup features.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final provider =
                  Provider.of<ContactsProvider>(context, listen: false);
              try {
                await provider.signOutFromGoogle();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Successfully signed out from Google Drive'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Sign out failed: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  void _showRestoreResultDialog(BuildContext context, dynamic result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restore Results'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (result is Map<String, dynamic>) ...[
              Text('Contacts restored: ${result['imported'] ?? 0}'),
              Text('Contacts skipped: ${result['skipped'] ?? 0}'),
              if (result['errors'] is int && (result['errors'] as int) > 0) ...[
                const SizedBox(height: 8),
                Text('Errors encountered: ${result['errors']}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.orange)),
              ] else if (result['errors'] is List &&
                  (result['errors'] as List).isNotEmpty) ...[
                const SizedBox(height: 8),
                const Text('Errors:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                ...((result['errors'] as List).take(3).map((error) =>
                    Text('• $error', style: const TextStyle(fontSize: 12)))),
                if ((result['errors'] as List).length > 3)
                  Text(
                      '... and ${(result['errors'] as List).length - 3} more errors'),
              ],
            ] else ...[
              const Text('Restore completed successfully'),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
