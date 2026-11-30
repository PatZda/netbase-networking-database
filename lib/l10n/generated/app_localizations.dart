import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_is.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bg'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('de', 'AT'),
    Locale('el'),
    Locale('en'),
    Locale('en', 'GB'),
    Locale('es'),
    Locale('et'),
    Locale('fi'),
    Locale('fr'),
    Locale('ga'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('is'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('lt'),
    Locale('lv'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('tr'),
    Locale('uk'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'NetBase'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get addContact;

  /// No description provided for @editContact.
  ///
  /// In en, this message translates to:
  /// **'Edit Contact'**
  String get editContact;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @followsDeviceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Uses your device language'**
  String get followsDeviceLanguage;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabled;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @xlsxExportStyle.
  ///
  /// In en, this message translates to:
  /// **'XLSX Export Style'**
  String get xlsxExportStyle;

  /// No description provided for @premiumAppearance.
  ///
  /// In en, this message translates to:
  /// **'Premium Appearance'**
  String get premiumAppearance;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// No description provided for @upgradeToPremium.
  ///
  /// In en, this message translates to:
  /// **'Get Premium for less'**
  String get upgradeToPremium;

  /// No description provided for @premiumDescription.
  ///
  /// In en, this message translates to:
  /// **'Unlock unlimited contacts, Google Drive backup, all XLSX styles, and future updates.'**
  String get premiumDescription;

  /// No description provided for @premiumLaunchOffer.
  ///
  /// In en, this message translates to:
  /// **'Launch offer: Premium Lifetime now for less.'**
  String get premiumLaunchOffer;

  /// No description provided for @premiumPriceInfo.
  ///
  /// In en, this message translates to:
  /// **'Today: {price}. Regular price later: 79.99 zł.'**
  String premiumPriceInfo(Object price);

  /// No description provided for @freeVsPremium.
  ///
  /// In en, this message translates to:
  /// **'Free vs Premium'**
  String get freeVsPremium;

  /// No description provided for @freeContactsLimit.
  ///
  /// In en, this message translates to:
  /// **'Free: up to 10 contacts'**
  String get freeContactsLimit;

  /// No description provided for @freeGoogleDriveLocked.
  ///
  /// In en, this message translates to:
  /// **'Free: Google Drive backup locked'**
  String get freeGoogleDriveLocked;

  /// No description provided for @freeStandardXlsxOnly.
  ///
  /// In en, this message translates to:
  /// **'Free: Standard Light XLSX style only'**
  String get freeStandardXlsxOnly;

  /// No description provided for @premiumUnlimitedContacts.
  ///
  /// In en, this message translates to:
  /// **'Premium: unlimited contacts'**
  String get premiumUnlimitedContacts;

  /// No description provided for @premiumGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Premium: Google Drive backup and restore'**
  String get premiumGoogleDrive;

  /// No description provided for @premiumAllXlsxStyles.
  ///
  /// In en, this message translates to:
  /// **'Premium: all XLSX styles'**
  String get premiumAllXlsxStyles;

  /// No description provided for @premiumFutureUpdates.
  ///
  /// In en, this message translates to:
  /// **'Premium: future updates included'**
  String get premiumFutureUpdates;

  /// No description provided for @buyPremium.
  ///
  /// In en, this message translates to:
  /// **'Buy Premium'**
  String get buyPremium;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// No description provided for @premiumActive.
  ///
  /// In en, this message translates to:
  /// **'Premium active'**
  String get premiumActive;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @premiumRequired.
  ///
  /// In en, this message translates to:
  /// **'Premium required'**
  String get premiumRequired;

  /// No description provided for @contactLimitReachedMessage.
  ///
  /// In en, this message translates to:
  /// **'The free version lets you save up to 10 contacts. Upgrade to Premium to keep adding contacts.'**
  String get contactLimitReachedMessage;

  /// No description provided for @googleDrivePremiumMessage.
  ///
  /// In en, this message translates to:
  /// **'Google Drive backup is available in Premium.'**
  String get googleDrivePremiumMessage;

  /// No description provided for @xlsxStylePremiumMessage.
  ///
  /// In en, this message translates to:
  /// **'Additional XLSX styles are available in Premium.'**
  String get xlsxStylePremiumMessage;

  /// No description provided for @googleDrive.
  ///
  /// In en, this message translates to:
  /// **'Google Drive'**
  String get googleDrive;

  /// No description provided for @connectGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive'**
  String get connectGoogleDrive;

  /// No description provided for @createBackupAndEnableAutoBackup.
  ///
  /// In en, this message translates to:
  /// **'Create backup file and enable Auto Backup'**
  String get createBackupAndEnableAutoBackup;

  /// No description provided for @googleDriveError.
  ///
  /// In en, this message translates to:
  /// **'Google Drive error'**
  String get googleDriveError;

  /// No description provided for @googleDriveConnected.
  ///
  /// In en, this message translates to:
  /// **'Google Drive connected'**
  String get googleDriveConnected;

  /// No description provided for @connectedAccount.
  ///
  /// In en, this message translates to:
  /// **'Connected account'**
  String get connectedAccount;

  /// No description provided for @autoBackup.
  ///
  /// In en, this message translates to:
  /// **'Auto Backup'**
  String get autoBackup;

  /// No description provided for @backupNow.
  ///
  /// In en, this message translates to:
  /// **'Backup now'**
  String get backupNow;

  /// No description provided for @saveCurrentXlsxToGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Save current XLSX to Google Drive'**
  String get saveCurrentXlsxToGoogleDrive;

  /// No description provided for @restoreFromGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Restore from Google Drive'**
  String get restoreFromGoogleDrive;

  /// No description provided for @importNewestXlsxFromGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Import newest XLSX from Google Drive'**
  String get importNewestXlsxFromGoogleDrive;

  /// No description provided for @disconnectGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Google Drive'**
  String get disconnectGoogleDrive;

  /// No description provided for @turnsOffAutoBackup.
  ///
  /// In en, this message translates to:
  /// **'Turns off Auto Backup on this device'**
  String get turnsOffAutoBackup;

  /// No description provided for @lastDriveWarning.
  ///
  /// In en, this message translates to:
  /// **'Last Drive warning'**
  String get lastDriveWarning;

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'Data Management'**
  String get dataManagement;

  /// No description provided for @exportContacts.
  ///
  /// In en, this message translates to:
  /// **'Export Contacts'**
  String get exportContacts;

  /// No description provided for @importContacts.
  ///
  /// In en, this message translates to:
  /// **'Import Contacts'**
  String get importContacts;

  /// No description provided for @saveXlsxToLocalNetBaseFolder.
  ///
  /// In en, this message translates to:
  /// **'Save XLSX to local NetBase folder'**
  String get saveXlsxToLocalNetBaseFolder;

  /// No description provided for @importLatestXlsxFromNetBaseFolder.
  ///
  /// In en, this message translates to:
  /// **'Import latest XLSX from NetBase folder'**
  String get importLatestXlsxFromNetBaseFolder;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @totalContacts.
  ///
  /// In en, this message translates to:
  /// **'Total Contacts'**
  String get totalContacts;

  /// No description provided for @favoriteContacts.
  ///
  /// In en, this message translates to:
  /// **'Favorite Contacts'**
  String get favoriteContacts;

  /// No description provided for @totalTags.
  ///
  /// In en, this message translates to:
  /// **'Total Tags'**
  String get totalTags;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get appVersion;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @helpAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpAndSupport;

  /// No description provided for @privacyPolicyBody.
  ///
  /// In en, this message translates to:
  /// **'NetBase Privacy Policy\n\n1. Data Collection\nNetBase stores your contact information locally on your device. We do not collect or transmit your personal data to external servers.\n\n2. Data Storage\nAll contact data is stored locally using SQLite database. Optional Google Drive backup requires your explicit consent.\n\n3. Permissions\nThe app may request permissions for contacts, storage, and camera to provide full functionality.\n\n4. Third-party Services\nGoogle Drive integration is optional and follows Google\'s privacy policy.'**
  String get privacyPolicyBody;

  /// No description provided for @helpAndSupportBody.
  ///
  /// In en, this message translates to:
  /// **'NetBase Help\n\nGetting Started:\n• Tap the + button to add your first contact\n• Use tags to organize contacts by interests or groups\n• Swipe left on contacts to mark as favorite\n• Swipe right to delete contacts\n\nFeatures:\n• Search contacts by name, email, or phone\n• Filter by categories and tags\n• Dark/light theme support\n• Local data storage for privacy\n\nNeed more help?\nContact us at pat.zdziabek@gmail.com'**
  String get helpAndSupportBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @unfavorite.
  ///
  /// In en, this message translates to:
  /// **'Unfavorite'**
  String get unfavorite;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose File'**
  String get chooseFile;

  /// No description provided for @importLatest.
  ///
  /// In en, this message translates to:
  /// **'Import Latest'**
  String get importLatest;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @contactsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 contacts} =1{1 contact} other{{count} contacts}}'**
  String contactsCount(int count);

  /// No description provided for @searchContacts.
  ///
  /// In en, this message translates to:
  /// **'Search contacts...'**
  String get searchContacts;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @showAllContacts.
  ///
  /// In en, this message translates to:
  /// **'Show all contacts'**
  String get showAllContacts;

  /// No description provided for @showFavoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Show favorites only'**
  String get showFavoritesOnly;

  /// No description provided for @errorLoadingContacts.
  ///
  /// In en, this message translates to:
  /// **'Error loading contacts'**
  String get errorLoadingContacts;

  /// No description provided for @noContactsFound.
  ///
  /// In en, this message translates to:
  /// **'No contacts found'**
  String get noContactsFound;

  /// No description provided for @noContactsYet.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get noContactsYet;

  /// No description provided for @tryAdjustingFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters'**
  String get tryAdjustingFilters;

  /// No description provided for @addFirstContactToStart.
  ///
  /// In en, this message translates to:
  /// **'Add your first contact to get started'**
  String get addFirstContactToStart;

  /// No description provided for @contactDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String contactDeleted(Object name);

  /// No description provided for @contactSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'{isEditing, select, true{{name} updated} false{{name} added successfully} other{{name} added successfully}}'**
  String contactSavedMessage(Object name, String isEditing);

  /// No description provided for @failedToSaveContactAction.
  ///
  /// In en, this message translates to:
  /// **'{isEditing, select, true{Failed to update contact: {error}} false{Failed to add contact: {error}} other{Failed to save contact: {error}}}'**
  String failedToSaveContactAction(Object error, String isEditing);

  /// No description provided for @basicInformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicInformation;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInformation;

  /// No description provided for @socialMedia.
  ///
  /// In en, this message translates to:
  /// **'Social Media'**
  String get socialMedia;

  /// No description provided for @noSocialLinksAdded.
  ///
  /// In en, this message translates to:
  /// **'No social links added'**
  String get noSocialLinksAdded;

  /// No description provided for @addSocialLink.
  ///
  /// In en, this message translates to:
  /// **'Add social link'**
  String get addSocialLink;

  /// No description provided for @editSocialLink.
  ///
  /// In en, this message translates to:
  /// **'Edit Social Link'**
  String get editSocialLink;

  /// No description provided for @platform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get platform;

  /// No description provided for @customPlatformName.
  ///
  /// In en, this message translates to:
  /// **'Custom platform name'**
  String get customPlatformName;

  /// No description provided for @profileUrl.
  ///
  /// In en, this message translates to:
  /// **'Profile URL'**
  String get profileUrl;

  /// No description provided for @urlCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'URL cannot be empty'**
  String get urlCannotBeEmpty;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @workInformation.
  ///
  /// In en, this message translates to:
  /// **'Work Information'**
  String get workInformation;

  /// No description provided for @organization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get organization;

  /// No description provided for @additionalInformation.
  ///
  /// In en, this message translates to:
  /// **'Additional Information'**
  String get additionalInformation;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFromFavorites;

  /// No description provided for @addedToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Added to favorites'**
  String get addedToFavorites;

  /// No description provided for @removedFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites'**
  String get removedFromFavorites;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @contactCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Contact copied to clipboard'**
  String get contactCopiedToClipboard;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @jobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get jobTitle;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @saveContact.
  ///
  /// In en, this message translates to:
  /// **'Save Contact'**
  String get saveContact;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @savingContact.
  ///
  /// In en, this message translates to:
  /// **'Saving contact...'**
  String get savingContact;

  /// No description provided for @savingChanges.
  ///
  /// In en, this message translates to:
  /// **'Saving changes...'**
  String get savingChanges;

  /// No description provided for @firstNameRequired.
  ///
  /// In en, this message translates to:
  /// **'First name is required'**
  String get firstNameRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get invalidEmail;

  /// No description provided for @invalidWebsite.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid website'**
  String get invalidWebsite;

  /// No description provided for @contactUpdated.
  ///
  /// In en, this message translates to:
  /// **'Contact updated'**
  String get contactUpdated;

  /// No description provided for @contactSaved.
  ///
  /// In en, this message translates to:
  /// **'Contact saved'**
  String get contactSaved;

  /// No description provided for @failedToSaveContact.
  ///
  /// In en, this message translates to:
  /// **'Failed to save contact'**
  String get failedToSaveContact;

  /// No description provided for @deleteContact.
  ///
  /// In en, this message translates to:
  /// **'Delete Contact'**
  String get deleteContact;

  /// No description provided for @confirmDeleteContact.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}?'**
  String confirmDeleteContact(Object name);

  /// No description provided for @searchTags.
  ///
  /// In en, this message translates to:
  /// **'Search tags...'**
  String get searchTags;

  /// No description provided for @createTag.
  ///
  /// In en, this message translates to:
  /// **'Create Tag'**
  String get createTag;

  /// No description provided for @editTag.
  ///
  /// In en, this message translates to:
  /// **'Edit Tag'**
  String get editTag;

  /// No description provided for @tagName.
  ///
  /// In en, this message translates to:
  /// **'Tag Name'**
  String get tagName;

  /// No description provided for @enterTagName.
  ///
  /// In en, this message translates to:
  /// **'Enter tag name'**
  String get enterTagName;

  /// No description provided for @tagNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Tag name is required'**
  String get tagNameRequired;

  /// No description provided for @tagNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Tag name must be 50 characters or less'**
  String get tagNameTooLong;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @tagPreview.
  ///
  /// In en, this message translates to:
  /// **'Tag Preview'**
  String get tagPreview;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @tagCreated.
  ///
  /// In en, this message translates to:
  /// **'Tag \"{name}\" created'**
  String tagCreated(Object name);

  /// No description provided for @tagUpdated.
  ///
  /// In en, this message translates to:
  /// **'Tag \"{name}\" updated'**
  String tagUpdated(Object name);

  /// No description provided for @tagDeleted.
  ///
  /// In en, this message translates to:
  /// **'Tag \"{name}\" deleted'**
  String tagDeleted(Object name);

  /// No description provided for @failedToCreateTag.
  ///
  /// In en, this message translates to:
  /// **'Failed to create tag: {error}'**
  String failedToCreateTag(Object error);

  /// No description provided for @failedToUpdateTag.
  ///
  /// In en, this message translates to:
  /// **'Failed to update tag: {error}'**
  String failedToUpdateTag(Object error);

  /// No description provided for @failedToDeleteTag.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete tag: {error}'**
  String failedToDeleteTag(Object error);

  /// No description provided for @deleteTag.
  ///
  /// In en, this message translates to:
  /// **'Delete Tag'**
  String get deleteTag;

  /// No description provided for @confirmDeleteTag.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String confirmDeleteTag(Object name);

  /// No description provided for @tagUsedByContacts.
  ///
  /// In en, this message translates to:
  /// **'This tag is used by {count, plural, =1{1 contact} other{{count} contacts}}. It will be removed from all contacts.'**
  String tagUsedByContacts(int count);

  /// No description provided for @noTagsYet.
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get noTagsYet;

  /// No description provided for @noTagsFound.
  ///
  /// In en, this message translates to:
  /// **'No tags found'**
  String get noTagsFound;

  /// No description provided for @createFirstTag.
  ///
  /// In en, this message translates to:
  /// **'Create your first tag to organize contacts'**
  String get createFirstTag;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term'**
  String get tryDifferentSearch;

  /// No description provided for @tagContactCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 contacts} =1{1 contact} other{{count} contacts}}'**
  String tagContactCount(int count);

  /// No description provided for @searchOrCreateTags.
  ///
  /// In en, this message translates to:
  /// **'Search or create tags'**
  String get searchOrCreateTags;

  /// No description provided for @selectedTags.
  ///
  /// In en, this message translates to:
  /// **'Selected Tags'**
  String get selectedTags;

  /// No description provided for @availableTags.
  ///
  /// In en, this message translates to:
  /// **'Available Tags'**
  String get availableTags;

  /// No description provided for @createTagNamed.
  ///
  /// In en, this message translates to:
  /// **'Create \"{name}\"'**
  String createTagNamed(Object name);

  /// No description provided for @categoryPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get categoryPersonal;

  /// No description provided for @categoryWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get categoryWork;

  /// No description provided for @categoryFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get categoryFamily;

  /// No description provided for @categoryFriends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get categoryFriends;

  /// No description provided for @categoryBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get categoryBusiness;

  /// No description provided for @xlsxExportStylePremium.
  ///
  /// In en, this message translates to:
  /// **'XLSX Export Style (Premium)'**
  String get xlsxExportStylePremium;

  /// No description provided for @xlsxStyleStandardLight.
  ///
  /// In en, this message translates to:
  /// **'Standard Light'**
  String get xlsxStyleStandardLight;

  /// No description provided for @xlsxStyleDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get xlsxStyleDarkMode;

  /// No description provided for @xlsxStyleCorporateBlue.
  ///
  /// In en, this message translates to:
  /// **'Corporate Blue'**
  String get xlsxStyleCorporateBlue;

  /// No description provided for @xlsxStyleEmeraldGreen.
  ///
  /// In en, this message translates to:
  /// **'Emerald Green'**
  String get xlsxStyleEmeraldGreen;

  /// No description provided for @xlsxStyleMidnightPurple.
  ///
  /// In en, this message translates to:
  /// **'Midnight Purple'**
  String get xlsxStyleMidnightPurple;

  /// No description provided for @xlsxStyleOceanTeal.
  ///
  /// In en, this message translates to:
  /// **'Ocean Teal'**
  String get xlsxStyleOceanTeal;

  /// No description provided for @xlsxStyleRoseGold.
  ///
  /// In en, this message translates to:
  /// **'Rose Gold'**
  String get xlsxStyleRoseGold;

  /// No description provided for @exportContactsDialog.
  ///
  /// In en, this message translates to:
  /// **'NetBase will save an Excel (.xlsx) file to:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nThe file contains Contacts and Tags sheets.'**
  String get exportContactsDialog;

  /// No description provided for @importContactsDialog.
  ///
  /// In en, this message translates to:
  /// **'Import the newest Excel (.xlsx) file from the local NetBase folder.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nYou can also choose a specific XLSX file manually.'**
  String get importContactsDialog;

  /// No description provided for @exportingContacts.
  ///
  /// In en, this message translates to:
  /// **'Exporting contacts...'**
  String get exportingContacts;

  /// No description provided for @importingContacts.
  ///
  /// In en, this message translates to:
  /// **'Importing contacts...'**
  String get importingContacts;

  /// No description provided for @contactsExportedTo.
  ///
  /// In en, this message translates to:
  /// **'Contacts exported to {path}'**
  String contactsExportedTo(Object path);

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailed(Object error);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String importFailed(Object error);

  /// No description provided for @importResults.
  ///
  /// In en, this message translates to:
  /// **'Import Results'**
  String get importResults;

  /// No description provided for @totalContactsProcessed.
  ///
  /// In en, this message translates to:
  /// **'Total contacts processed: {count}'**
  String totalContactsProcessed(int count);

  /// No description provided for @successfullyImported.
  ///
  /// In en, this message translates to:
  /// **'Successfully imported: {count}'**
  String successfullyImported(int count);

  /// No description provided for @errors.
  ///
  /// In en, this message translates to:
  /// **'Errors: {count}'**
  String errors(int count);

  /// No description provided for @errorDetails.
  ///
  /// In en, this message translates to:
  /// **'Error details:'**
  String get errorDetails;

  /// No description provided for @andMoreErrors.
  ///
  /// In en, this message translates to:
  /// **'... and {count} more errors'**
  String andMoreErrors(int count);

  /// No description provided for @importCompleted.
  ///
  /// In en, this message translates to:
  /// **'Import completed: {success}/{total} contacts imported'**
  String importCompleted(int success, int total);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'bg',
        'cs',
        'da',
        'de',
        'el',
        'en',
        'es',
        'et',
        'fi',
        'fr',
        'ga',
        'hi',
        'hr',
        'hu',
        'id',
        'is',
        'it',
        'ja',
        'ko',
        'lt',
        'lv',
        'ms',
        'nb',
        'nl',
        'pl',
        'pt',
        'ro',
        'ru',
        'sk',
        'sl',
        'sq',
        'sr',
        'sv',
        'tr',
        'uk',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'de':
      {
        switch (locale.countryCode) {
          case 'AT':
            return AppLocalizationsDeAt();
        }
        break;
      }
    case 'en':
      {
        switch (locale.countryCode) {
          case 'GB':
            return AppLocalizationsEnGb();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'ga':
      return AppLocalizationsGa();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'is':
      return AppLocalizationsIs();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
