// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Hem';

  @override
  String get addContact => 'Lägg till kontakt';

  @override
  String get editContact => 'Redigera kontakt';

  @override
  String get tags => 'Taggar';

  @override
  String get settings => 'Inställningar';

  @override
  String get appearance => 'Utseende';

  @override
  String get language => 'Språk';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get followsDeviceLanguage => 'Använder enhetens språk';

  @override
  String get darkMode => 'Mörkt läge';

  @override
  String get enabled => 'Aktiverat';

  @override
  String get disabled => 'Inaktiverat';

  @override
  String get xlsxExportStyle => 'XLSX-exportstil';

  @override
  String get premiumAppearance => 'Premiumutseende';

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
  String get connectGoogleDrive => 'Anslut Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Skapa säkerhetskopia och aktivera automatisk backup';

  @override
  String get googleDriveError => 'Google Drive-fel';

  @override
  String get googleDriveConnected => 'Google Drive ansluten';

  @override
  String get connectedAccount => 'Anslutet konto';

  @override
  String get autoBackup => 'Automatisk backup';

  @override
  String get backupNow => 'Säkerhetskopiera nu';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Spara aktuell XLSX i Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Återställ från Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importera senaste XLSX från Google Drive';

  @override
  String get disconnectGoogleDrive => 'Koppla från Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Stänger av automatisk backup på den här enheten';

  @override
  String get lastDriveWarning => 'Senaste Drive-varning';

  @override
  String get dataManagement => 'Datahantering';

  @override
  String get exportContacts => 'Exportera kontakter';

  @override
  String get importContacts => 'Importera kontakter';

  @override
  String get saveXlsxToLocalNetBaseFolder => 'Spara XLSX i lokal NetBase-mapp';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importera senaste XLSX från NetBase-mappen';

  @override
  String get statistics => 'Statistik';

  @override
  String get totalContacts => 'Kontakter totalt';

  @override
  String get favoriteContacts => 'Favoritkontakter';

  @override
  String get totalTags => 'Taggar totalt';

  @override
  String get about => 'Om';

  @override
  String get appVersion => 'Appversion';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Hjälp och support';

  @override
  String get privacyPolicyBody =>
      'NetBase integritetspolicy\n\n1. Datainsamling\nNetBase sparar din kontaktinformation lokalt på din enhet. Vi samlar inte in eller skickar dina personuppgifter till externa servrar.\n\n2. Datalagring\nAlla kontaktdata sparas lokalt i en SQLite-databas. Valfri säkerhetskopiering till Google Drive kräver ditt uttryckliga samtycke.\n\n3. Behörigheter\nAppen kan begära behörigheter till kontakter, lagring och kamera för att kunna erbjuda full funktionalitet.\n\n4. Tredjepartstjänster\nIntegrationen med Google Drive är valfri och följer Googles integritetspolicy.';

  @override
  String get helpAndSupportBody =>
      'NetBase hjälp\n\nKom igång:\n• Tryck på +-knappen för att lägga till din första kontakt\n• Använd taggar för att organisera kontakter efter intressen eller grupper\n• Svep åt vänster på en kontakt för att markera den som favorit\n• Svep åt höger på en kontakt för att radera den\n\nFunktioner:\n• Sök kontakter efter namn, e-post eller telefon\n• Filtrera efter kategorier och taggar\n• Stöd för mörkt och ljust tema\n• Lokal datalagring för bättre integritet\n\nBehöver du mer hjälp?\nKontakta oss på pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Avbryt';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Radera';

  @override
  String get close => 'Stäng';

  @override
  String get edit => 'Redigera';

  @override
  String get share => 'Dela';

  @override
  String get save => 'Spara';

  @override
  String get retry => 'Försök igen';

  @override
  String get undo => 'Ångra';

  @override
  String get favorite => 'Favorit';

  @override
  String get unfavorite => 'Ta bort från favoriter';

  @override
  String get chooseFile => 'Välj fil';

  @override
  String get importLatest => 'Importera senaste';

  @override
  String get export => 'Exportera';

  @override
  String get import => 'Importera';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakter',
      one: '1 kontakt',
      zero: '0 kontakter',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Sök kontakter...';

  @override
  String get clearSearch => 'Rensa sökning';

  @override
  String get showAllContacts => 'Visa alla kontakter';

  @override
  String get showFavoritesOnly => 'Visa endast favoriter';

  @override
  String get errorLoadingContacts => 'Fel vid inläsning av kontakter';

  @override
  String get noContactsFound => 'Inga kontakter hittades';

  @override
  String get noContactsYet => 'Inga kontakter ännu';

  @override
  String get tryAdjustingFilters => 'Försök justera filtren';

  @override
  String get addFirstContactToStart =>
      'Lägg till din första kontakt för att komma igång';

  @override
  String contactDeleted(Object name) {
    return '$name raderad';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name uppdaterad',
        'false': '$name tillagd',
        'other': '$name sparad',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kunde inte uppdatera kontakt: $error',
        'false': 'Kunde inte lägga till kontakt: $error',
        'other': 'Kunde inte spara kontakt: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Grundläggande information';

  @override
  String get contactInformation => 'Kontaktinformation';

  @override
  String get socialMedia => 'Sociala medier';

  @override
  String get noSocialLinksAdded =>
      'Inga länkar till sociala medier har lagts till';

  @override
  String get addSocialLink => 'Lägg till länk till sociala medier';

  @override
  String get editSocialLink => 'Redigera länk till sociala medier';

  @override
  String get platform => 'Plattform';

  @override
  String get customPlatformName => 'Anpassat plattformsnamn';

  @override
  String get profileUrl => 'Profil-URL';

  @override
  String get urlCannotBeEmpty => 'URL får inte vara tom';

  @override
  String get other => 'Annat';

  @override
  String get workInformation => 'Arbetsinformation';

  @override
  String get organization => 'Organisation';

  @override
  String get additionalInformation => 'Ytterligare information';

  @override
  String get addToFavorites => 'Lägg till i favoriter';

  @override
  String get removeFromFavorites => 'Ta bort från favoriter';

  @override
  String get addedToFavorites => 'Tillagd i favoriter';

  @override
  String get removedFromFavorites => 'Borttagen från favoriter';

  @override
  String get copiedToClipboard => 'Kopierat till urklipp';

  @override
  String get contactCopiedToClipboard => 'Kontakt kopierad till urklipp';

  @override
  String get firstName => 'Förnamn';

  @override
  String get lastName => 'Efternamn';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-post';

  @override
  String get address => 'Adress';

  @override
  String get website => 'Webbplats';

  @override
  String get company => 'Företag';

  @override
  String get jobTitle => 'Befattning';

  @override
  String get category => 'Kategori';

  @override
  String get categories => 'Kategorier';

  @override
  String get notes => 'Anteckningar';

  @override
  String get saveContact => 'Spara kontakt';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get savingContact => 'Sparar kontakt...';

  @override
  String get savingChanges => 'Sparar ändringar...';

  @override
  String get firstNameRequired => 'Förnamn krävs';

  @override
  String get invalidEmail => 'Ange en giltig e-postadress';

  @override
  String get invalidWebsite => 'Ange en giltig webbplats';

  @override
  String get contactUpdated => 'Kontakt uppdaterad';

  @override
  String get contactSaved => 'Kontakt sparad';

  @override
  String get failedToSaveContact => 'Kunde inte spara kontakt';

  @override
  String get deleteContact => 'Radera kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Är du säker på att du vill radera $name?';
  }

  @override
  String get searchTags => 'Sök taggar...';

  @override
  String get createTag => 'Skapa tagg';

  @override
  String get editTag => 'Redigera tagg';

  @override
  String get tagName => 'Taggnamn';

  @override
  String get enterTagName => 'Ange taggnamn';

  @override
  String get tagNameRequired => 'Taggnamn krävs';

  @override
  String get tagNameTooLong => 'Taggnamn får vara högst 50 tecken';

  @override
  String get color => 'Färg';

  @override
  String get tagPreview => 'Förhandsvisning av tagg';

  @override
  String get update => 'Uppdatera';

  @override
  String tagCreated(Object name) {
    return 'Taggen \"$name\" skapades';
  }

  @override
  String tagUpdated(Object name) {
    return 'Taggen \"$name\" uppdaterades';
  }

  @override
  String tagDeleted(Object name) {
    return 'Taggen \"$name\" raderades';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Kunde inte skapa tagg: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Kunde inte uppdatera tagg: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Kunde inte radera tagg: $error';
  }

  @override
  String get deleteTag => 'Radera tagg';

  @override
  String confirmDeleteTag(Object name) {
    return 'Är du säker på att du vill radera \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakter',
      one: '1 kontakt',
    );
    return 'Den här taggen används av $_temp0. Den tas bort från alla kontakter.';
  }

  @override
  String get noTagsYet => 'Inga taggar ännu';

  @override
  String get noTagsFound => 'Inga taggar hittades';

  @override
  String get createFirstTag =>
      'Skapa din första tagg för att organisera kontakter';

  @override
  String get tryDifferentSearch => 'Försök med en annan sökterm';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakter',
      one: '1 kontakt',
      zero: '0 kontakter',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Sök eller skapa taggar';

  @override
  String get selectedTags => 'Valda taggar';

  @override
  String get availableTags => 'Tillgängliga taggar';

  @override
  String createTagNamed(Object name) {
    return 'Skapa \"$name\"';
  }

  @override
  String get categoryPersonal => 'Personligt';

  @override
  String get categoryWork => 'Arbete';

  @override
  String get categoryFamily => 'Familj';

  @override
  String get categoryFriends => 'Vänner';

  @override
  String get categoryBusiness => 'Affärer';

  @override
  String get xlsxExportStylePremium => 'XLSX-exportstil (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standard ljus';

  @override
  String get xlsxStyleDarkMode => 'Mörkt läge';

  @override
  String get xlsxStyleCorporateBlue => 'Företagsblå';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdgrön';

  @override
  String get xlsxStyleMidnightPurple => 'Midnattslila';

  @override
  String get xlsxStyleOceanTeal => 'Havsteal';

  @override
  String get xlsxStyleRoseGold => 'Roséguld';

  @override
  String get exportContactsDialog =>
      'NetBase sparar en Excel-fil (.xlsx) till:\n\nAndroid: Downloads/NetBase\niPhone: Filer > På min iPhone > NetBase > NetBase\n\nFilen innehåller bladen Contacts och Tags.';

  @override
  String get importContactsDialog =>
      'Importera den senaste Excel-filen (.xlsx) från den lokala NetBase-mappen.\n\nAndroid: Downloads/NetBase\niPhone: Filer > På min iPhone > NetBase > NetBase\n\nDu kan också välja en specifik XLSX-fil manuellt.';

  @override
  String get exportingContacts => 'Exporterar kontakter...';

  @override
  String get importingContacts => 'Importerar kontakter...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakter exporterade till $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Export misslyckades: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import misslyckades: $error';
  }

  @override
  String get importResults => 'Importresultat';

  @override
  String totalContactsProcessed(int count) {
    return 'Bearbetade kontakter: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Importerade: $count';
  }

  @override
  String errors(int count) {
    return 'Fel: $count';
  }

  @override
  String get errorDetails => 'Feldetaljer:';

  @override
  String andMoreErrors(int count) {
    return '... och $count fel till';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import klar: $success/$total kontakter importerade';
  }
}
