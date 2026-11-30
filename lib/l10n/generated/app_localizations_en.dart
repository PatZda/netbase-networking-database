// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Home';

  @override
  String get addContact => 'Add Contact';

  @override
  String get editContact => 'Edit Contact';

  @override
  String get tags => 'Tags';

  @override
  String get settings => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get followsDeviceLanguage => 'Uses your device language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enabled => 'Enabled';

  @override
  String get disabled => 'Disabled';

  @override
  String get xlsxExportStyle => 'XLSX Export Style';

  @override
  String get premiumAppearance => 'Premium Appearance';

  @override
  String get premium => 'Premium';

  @override
  String get upgradeToPremium => 'Get Premium for less';

  @override
  String get premiumDescription =>
      'Unlock unlimited contacts, Google Drive backup, all XLSX styles, and future updates.';

  @override
  String get premiumLaunchOffer =>
      'Launch offer: Premium Lifetime now for less.';

  @override
  String premiumPriceInfo(Object price) {
    return 'Today: $price. Regular price later: 79.99 zł.';
  }

  @override
  String get freeVsPremium => 'Free vs Premium';

  @override
  String get freeContactsLimit => 'Free: up to 10 contacts';

  @override
  String get freeGoogleDriveLocked => 'Free: Google Drive backup locked';

  @override
  String get freeStandardXlsxOnly => 'Free: Standard Light XLSX style only';

  @override
  String get premiumUnlimitedContacts => 'Premium: unlimited contacts';

  @override
  String get premiumGoogleDrive => 'Premium: Google Drive backup and restore';

  @override
  String get premiumAllXlsxStyles => 'Premium: all XLSX styles';

  @override
  String get premiumFutureUpdates => 'Premium: future updates included';

  @override
  String get buyPremium => 'Buy Premium';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get premiumActive => 'Premium active';

  @override
  String get loading => 'Loading...';

  @override
  String get premiumRequired => 'Premium required';

  @override
  String get contactLimitReachedMessage =>
      'The free version lets you save up to 10 contacts. Upgrade to Premium to keep adding contacts.';

  @override
  String get googleDrivePremiumMessage =>
      'Google Drive backup is available in Premium.';

  @override
  String get xlsxStylePremiumMessage =>
      'Additional XLSX styles are available in Premium.';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get connectGoogleDrive => 'Connect Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Create backup file and enable Auto Backup';

  @override
  String get googleDriveError => 'Google Drive error';

  @override
  String get googleDriveConnected => 'Google Drive connected';

  @override
  String get connectedAccount => 'Connected account';

  @override
  String get autoBackup => 'Auto Backup';

  @override
  String get backupNow => 'Backup now';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Save current XLSX to Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Restore from Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Import newest XLSX from Google Drive';

  @override
  String get disconnectGoogleDrive => 'Disconnect Google Drive';

  @override
  String get turnsOffAutoBackup => 'Turns off Auto Backup on this device';

  @override
  String get lastDriveWarning => 'Last Drive warning';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get exportContacts => 'Export Contacts';

  @override
  String get importContacts => 'Import Contacts';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Save XLSX to local NetBase folder';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Import latest XLSX from NetBase folder';

  @override
  String get statistics => 'Statistics';

  @override
  String get totalContacts => 'Total Contacts';

  @override
  String get favoriteContacts => 'Favorite Contacts';

  @override
  String get totalTags => 'Total Tags';

  @override
  String get about => 'About';

  @override
  String get appVersion => 'App Version';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Help & Support';

  @override
  String get privacyPolicyBody =>
      'NetBase Privacy Policy\n\n1. Data Collection\nNetBase stores your contact information locally on your device. We do not collect or transmit your personal data to external servers.\n\n2. Data Storage\nAll contact data is stored locally using SQLite database. Optional Google Drive backup requires your explicit consent.\n\n3. Permissions\nThe app may request permissions for contacts, storage, and camera to provide full functionality.\n\n4. Third-party Services\nGoogle Drive integration is optional and follows Google\'s privacy policy.';

  @override
  String get helpAndSupportBody =>
      'NetBase Help\n\nGetting Started:\n• Tap the + button to add your first contact\n• Use tags to organize contacts by interests or groups\n• Swipe left on contacts to mark as favorite\n• Swipe right to delete contacts\n\nFeatures:\n• Search contacts by name, email, or phone\n• Filter by categories and tags\n• Dark/light theme support\n• Local data storage for privacy\n\nNeed more help?\nContact us at pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get edit => 'Edit';

  @override
  String get share => 'Share';

  @override
  String get save => 'Save';

  @override
  String get retry => 'Retry';

  @override
  String get undo => 'Undo';

  @override
  String get favorite => 'Favorite';

  @override
  String get unfavorite => 'Unfavorite';

  @override
  String get chooseFile => 'Choose File';

  @override
  String get importLatest => 'Import Latest';

  @override
  String get export => 'Export';

  @override
  String get import => 'Import';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
      zero: '0 contacts',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Search contacts...';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get showAllContacts => 'Show all contacts';

  @override
  String get showFavoritesOnly => 'Show favorites only';

  @override
  String get errorLoadingContacts => 'Error loading contacts';

  @override
  String get noContactsFound => 'No contacts found';

  @override
  String get noContactsYet => 'No contacts yet';

  @override
  String get tryAdjustingFilters => 'Try adjusting your filters';

  @override
  String get addFirstContactToStart => 'Add your first contact to get started';

  @override
  String contactDeleted(Object name) {
    return '$name deleted';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name updated',
        'false': '$name added successfully',
        'other': '$name added successfully',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Failed to update contact: $error',
        'false': 'Failed to add contact: $error',
        'other': 'Failed to save contact: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Basic Information';

  @override
  String get contactInformation => 'Contact Information';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get noSocialLinksAdded => 'No social links added';

  @override
  String get addSocialLink => 'Add social link';

  @override
  String get editSocialLink => 'Edit Social Link';

  @override
  String get platform => 'Platform';

  @override
  String get customPlatformName => 'Custom platform name';

  @override
  String get profileUrl => 'Profile URL';

  @override
  String get urlCannotBeEmpty => 'URL cannot be empty';

  @override
  String get other => 'Other';

  @override
  String get workInformation => 'Work Information';

  @override
  String get organization => 'Organization';

  @override
  String get additionalInformation => 'Additional Information';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String get removeFromFavorites => 'Remove from favorites';

  @override
  String get addedToFavorites => 'Added to favorites';

  @override
  String get removedFromFavorites => 'Removed from favorites';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get contactCopiedToClipboard => 'Contact copied to clipboard';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get phone => 'Phone';

  @override
  String get email => 'Email';

  @override
  String get address => 'Address';

  @override
  String get website => 'Website';

  @override
  String get company => 'Company';

  @override
  String get jobTitle => 'Job Title';

  @override
  String get category => 'Category';

  @override
  String get categories => 'Categories';

  @override
  String get notes => 'Notes';

  @override
  String get saveContact => 'Save Contact';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get savingContact => 'Saving contact...';

  @override
  String get savingChanges => 'Saving changes...';

  @override
  String get firstNameRequired => 'First name is required';

  @override
  String get invalidEmail => 'Please enter a valid email';

  @override
  String get invalidWebsite => 'Please enter a valid website';

  @override
  String get contactUpdated => 'Contact updated';

  @override
  String get contactSaved => 'Contact saved';

  @override
  String get failedToSaveContact => 'Failed to save contact';

  @override
  String get deleteContact => 'Delete Contact';

  @override
  String confirmDeleteContact(Object name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String get searchTags => 'Search tags...';

  @override
  String get createTag => 'Create Tag';

  @override
  String get editTag => 'Edit Tag';

  @override
  String get tagName => 'Tag Name';

  @override
  String get enterTagName => 'Enter tag name';

  @override
  String get tagNameRequired => 'Tag name is required';

  @override
  String get tagNameTooLong => 'Tag name must be 50 characters or less';

  @override
  String get color => 'Color';

  @override
  String get tagPreview => 'Tag Preview';

  @override
  String get update => 'Update';

  @override
  String tagCreated(Object name) {
    return 'Tag \"$name\" created';
  }

  @override
  String tagUpdated(Object name) {
    return 'Tag \"$name\" updated';
  }

  @override
  String tagDeleted(Object name) {
    return 'Tag \"$name\" deleted';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Failed to create tag: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Failed to update tag: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Failed to delete tag: $error';
  }

  @override
  String get deleteTag => 'Delete Tag';

  @override
  String confirmDeleteTag(Object name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
    );
    return 'This tag is used by $_temp0. It will be removed from all contacts.';
  }

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get noTagsFound => 'No tags found';

  @override
  String get createFirstTag => 'Create your first tag to organize contacts';

  @override
  String get tryDifferentSearch => 'Try a different search term';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
      zero: '0 contacts',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Search or create tags';

  @override
  String get selectedTags => 'Selected Tags';

  @override
  String get availableTags => 'Available Tags';

  @override
  String createTagNamed(Object name) {
    return 'Create \"$name\"';
  }

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Work';

  @override
  String get categoryFamily => 'Family';

  @override
  String get categoryFriends => 'Friends';

  @override
  String get categoryBusiness => 'Business';

  @override
  String get xlsxExportStylePremium => 'XLSX Export Style (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Standard Light';

  @override
  String get xlsxStyleDarkMode => 'Dark Mode';

  @override
  String get xlsxStyleCorporateBlue => 'Corporate Blue';

  @override
  String get xlsxStyleEmeraldGreen => 'Emerald Green';

  @override
  String get xlsxStyleMidnightPurple => 'Midnight Purple';

  @override
  String get xlsxStyleOceanTeal => 'Ocean Teal';

  @override
  String get xlsxStyleRoseGold => 'Rose Gold';

  @override
  String get exportContactsDialog =>
      'NetBase will save an Excel (.xlsx) file to:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nThe file contains Contacts and Tags sheets.';

  @override
  String get importContactsDialog =>
      'Import the newest Excel (.xlsx) file from the local NetBase folder.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nYou can also choose a specific XLSX file manually.';

  @override
  String get exportingContacts => 'Exporting contacts...';

  @override
  String get importingContacts => 'Importing contacts...';

  @override
  String contactsExportedTo(Object path) {
    return 'Contacts exported to $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Export failed: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import failed: $error';
  }

  @override
  String get importResults => 'Import Results';

  @override
  String totalContactsProcessed(int count) {
    return 'Total contacts processed: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Successfully imported: $count';
  }

  @override
  String errors(int count) {
    return 'Errors: $count';
  }

  @override
  String get errorDetails => 'Error details:';

  @override
  String andMoreErrors(int count) {
    return '... and $count more errors';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import completed: $success/$total contacts imported';
  }
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Home';

  @override
  String get addContact => 'Add Contact';

  @override
  String get editContact => 'Edit Contact';

  @override
  String get tags => 'Tags';

  @override
  String get settings => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get followsDeviceLanguage => 'Uses your device language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enabled => 'Enabled';

  @override
  String get disabled => 'Disabled';

  @override
  String get xlsxExportStyle => 'XLSX Export Style';

  @override
  String get premiumAppearance => 'Premium Appearance';

  @override
  String get premium => 'Premium';

  @override
  String get upgradeToPremium => 'Get Premium for less';

  @override
  String get premiumDescription =>
      'Unlock unlimited contacts, Google Drive backup, all XLSX styles, and future updates.';

  @override
  String get premiumLaunchOffer =>
      'Launch offer: Premium Lifetime now for less.';

  @override
  String premiumPriceInfo(Object price) {
    return 'Today: $price. Regular price later: 79.99 zł.';
  }

  @override
  String get freeVsPremium => 'Free vs Premium';

  @override
  String get freeContactsLimit => 'Free: up to 10 contacts';

  @override
  String get freeGoogleDriveLocked => 'Free: Google Drive backup locked';

  @override
  String get freeStandardXlsxOnly => 'Free: Standard Light XLSX style only';

  @override
  String get premiumUnlimitedContacts => 'Premium: unlimited contacts';

  @override
  String get premiumGoogleDrive => 'Premium: Google Drive backup and restore';

  @override
  String get premiumAllXlsxStyles => 'Premium: all XLSX styles';

  @override
  String get premiumFutureUpdates => 'Premium: future updates included';

  @override
  String get buyPremium => 'Buy Premium';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get premiumActive => 'Premium active';

  @override
  String get loading => 'Loading...';

  @override
  String get premiumRequired => 'Premium required';

  @override
  String get contactLimitReachedMessage =>
      'The free version lets you save up to 10 contacts. Upgrade to Premium to keep adding contacts.';

  @override
  String get googleDrivePremiumMessage =>
      'Google Drive backup is available in Premium.';

  @override
  String get xlsxStylePremiumMessage =>
      'Additional XLSX styles are available in Premium.';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get connectGoogleDrive => 'Connect Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Create backup file and enable Auto Backup';

  @override
  String get googleDriveError => 'Google Drive error';

  @override
  String get googleDriveConnected => 'Google Drive connected';

  @override
  String get connectedAccount => 'Connected account';

  @override
  String get autoBackup => 'Auto Backup';

  @override
  String get backupNow => 'Backup now';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Save current XLSX to Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Restore from Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Import newest XLSX from Google Drive';

  @override
  String get disconnectGoogleDrive => 'Disconnect Google Drive';

  @override
  String get turnsOffAutoBackup => 'Turns off Auto Backup on this device';

  @override
  String get lastDriveWarning => 'Last Drive warning';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get exportContacts => 'Export Contacts';

  @override
  String get importContacts => 'Import Contacts';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Save XLSX to local NetBase folder';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Import latest XLSX from NetBase folder';

  @override
  String get statistics => 'Statistics';

  @override
  String get totalContacts => 'Total Contacts';

  @override
  String get favoriteContacts => 'Favourite Contacts';

  @override
  String get totalTags => 'Total Tags';

  @override
  String get about => 'About';

  @override
  String get appVersion => 'App Version';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get helpAndSupport => 'Help & Support';

  @override
  String get privacyPolicyBody =>
      'NetBase Privacy Policy\n\n1. Data Collection\nNetBase stores your contact information locally on your device. We do not collect or transmit your personal data to external servers.\n\n2. Data Storage\nAll contact data is stored locally using SQLite database. Optional Google Drive backup requires your explicit consent.\n\n3. Permissions\nThe app may request permissions for contacts, storage, and camera to provide full functionality.\n\n4. Third-party Services\nGoogle Drive integration is optional and follows Google\'s privacy policy.';

  @override
  String get helpAndSupportBody =>
      'NetBase Help\n\nGetting Started:\n• Tap the + button to add your first contact\n• Use tags to organise contacts by interests or groups\n• Swipe left on contacts to mark as favourite\n• Swipe right to delete contacts\n\nFeatures:\n• Search contacts by name, email, or phone\n• Filter by categories and tags\n• Dark/light theme support\n• Local data storage for privacy\n\nNeed more help?\nContact us at pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get edit => 'Edit';

  @override
  String get share => 'Share';

  @override
  String get save => 'Save';

  @override
  String get retry => 'Retry';

  @override
  String get undo => 'Undo';

  @override
  String get favorite => 'Favourite';

  @override
  String get unfavorite => 'Unfavourite';

  @override
  String get chooseFile => 'Choose File';

  @override
  String get importLatest => 'Import Latest';

  @override
  String get export => 'Export';

  @override
  String get import => 'Import';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
      zero: '0 contacts',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Search contacts...';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get showAllContacts => 'Show all contacts';

  @override
  String get showFavoritesOnly => 'Show favourites only';

  @override
  String get errorLoadingContacts => 'Error loading contacts';

  @override
  String get noContactsFound => 'No contacts found';

  @override
  String get noContactsYet => 'No contacts yet';

  @override
  String get tryAdjustingFilters => 'Try adjusting your filters';

  @override
  String get addFirstContactToStart => 'Add your first contact to get started';

  @override
  String contactDeleted(Object name) {
    return '$name deleted';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name updated',
        'false': '$name added successfully',
        'other': '$name added successfully',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Failed to update contact: $error',
        'false': 'Failed to add contact: $error',
        'other': 'Failed to save contact: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Basic Information';

  @override
  String get contactInformation => 'Contact Information';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get noSocialLinksAdded => 'No social links added';

  @override
  String get addSocialLink => 'Add social link';

  @override
  String get editSocialLink => 'Edit Social Link';

  @override
  String get platform => 'Platform';

  @override
  String get customPlatformName => 'Custom platform name';

  @override
  String get profileUrl => 'Profile URL';

  @override
  String get urlCannotBeEmpty => 'URL cannot be empty';

  @override
  String get other => 'Other';

  @override
  String get workInformation => 'Work Information';

  @override
  String get organization => 'Organisation';

  @override
  String get additionalInformation => 'Additional Information';

  @override
  String get addToFavorites => 'Add to favourites';

  @override
  String get removeFromFavorites => 'Remove from favourites';

  @override
  String get addedToFavorites => 'Added to favourites';

  @override
  String get removedFromFavorites => 'Removed from favourites';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get contactCopiedToClipboard => 'Contact copied to clipboard';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get phone => 'Phone';

  @override
  String get email => 'Email';

  @override
  String get address => 'Address';

  @override
  String get website => 'Website';

  @override
  String get company => 'Company';

  @override
  String get jobTitle => 'Job Title';

  @override
  String get category => 'Category';

  @override
  String get categories => 'Categories';

  @override
  String get notes => 'Notes';

  @override
  String get saveContact => 'Save Contact';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get savingContact => 'Saving contact...';

  @override
  String get savingChanges => 'Saving changes...';

  @override
  String get firstNameRequired => 'First name is required';

  @override
  String get invalidEmail => 'Please enter a valid email';

  @override
  String get invalidWebsite => 'Please enter a valid website';

  @override
  String get contactUpdated => 'Contact updated';

  @override
  String get contactSaved => 'Contact saved';

  @override
  String get failedToSaveContact => 'Failed to save contact';

  @override
  String get deleteContact => 'Delete Contact';

  @override
  String confirmDeleteContact(Object name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String get searchTags => 'Search tags...';

  @override
  String get createTag => 'Create Tag';

  @override
  String get editTag => 'Edit Tag';

  @override
  String get tagName => 'Tag Name';

  @override
  String get enterTagName => 'Enter tag name';

  @override
  String get tagNameRequired => 'Tag name is required';

  @override
  String get tagNameTooLong => 'Tag name must be 50 characters or less';

  @override
  String get color => 'Colour';

  @override
  String get tagPreview => 'Tag Preview';

  @override
  String get update => 'Update';

  @override
  String tagCreated(Object name) {
    return 'Tag \"$name\" created';
  }

  @override
  String tagUpdated(Object name) {
    return 'Tag \"$name\" updated';
  }

  @override
  String tagDeleted(Object name) {
    return 'Tag \"$name\" deleted';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Failed to create tag: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Failed to update tag: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Failed to delete tag: $error';
  }

  @override
  String get deleteTag => 'Delete Tag';

  @override
  String confirmDeleteTag(Object name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
    );
    return 'This tag is used by $_temp0. It will be removed from all contacts.';
  }

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get noTagsFound => 'No tags found';

  @override
  String get createFirstTag => 'Create your first tag to organise contacts';

  @override
  String get tryDifferentSearch => 'Try a different search term';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
      zero: '0 contacts',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Search or create tags';

  @override
  String get selectedTags => 'Selected Tags';

  @override
  String get availableTags => 'Available Tags';

  @override
  String createTagNamed(Object name) {
    return 'Create \"$name\"';
  }

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Work';

  @override
  String get categoryFamily => 'Family';

  @override
  String get categoryFriends => 'Friends';

  @override
  String get categoryBusiness => 'Business';

  @override
  String get xlsxExportStylePremium => 'XLSX Export Style (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Standard Light';

  @override
  String get xlsxStyleDarkMode => 'Dark Mode';

  @override
  String get xlsxStyleCorporateBlue => 'Corporate Blue';

  @override
  String get xlsxStyleEmeraldGreen => 'Emerald Green';

  @override
  String get xlsxStyleMidnightPurple => 'Midnight Purple';

  @override
  String get xlsxStyleOceanTeal => 'Ocean Teal';

  @override
  String get xlsxStyleRoseGold => 'Rose Gold';

  @override
  String get exportContactsDialog =>
      'NetBase will save an Excel (.xlsx) file to:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nThe file contains Contacts and Tags sheets.';

  @override
  String get importContactsDialog =>
      'Import the newest Excel (.xlsx) file from the local NetBase folder.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nYou can also choose a specific XLSX file manually.';

  @override
  String get exportingContacts => 'Exporting contacts...';

  @override
  String get importingContacts => 'Importing contacts...';

  @override
  String contactsExportedTo(Object path) {
    return 'Contacts exported to $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Export failed: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import failed: $error';
  }

  @override
  String get importResults => 'Import Results';

  @override
  String totalContactsProcessed(int count) {
    return 'Total contacts processed: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Successfully imported: $count';
  }

  @override
  String errors(int count) {
    return 'Errors: $count';
  }

  @override
  String get errorDetails => 'Error details:';

  @override
  String andMoreErrors(int count) {
    return '... and $count more errors';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import completed: $success/$total contacts imported';
  }
}
