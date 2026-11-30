// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Sākums';

  @override
  String get addContact => 'Pievienot kontaktu';

  @override
  String get editContact => 'Rediģēt kontaktu';

  @override
  String get tags => 'Atzīmes';

  @override
  String get settings => 'Iestatījumi';

  @override
  String get appearance => 'Izskats';

  @override
  String get language => 'Valoda';

  @override
  String get systemDefault => 'Sistēmas noklusējums';

  @override
  String get followsDeviceLanguage => 'Izmanto ierīces valodu';

  @override
  String get darkMode => 'Tumšais režīms';

  @override
  String get enabled => 'Ieslēgts';

  @override
  String get disabled => 'Izslēgts';

  @override
  String get xlsxExportStyle => 'XLSX eksportēšanas stils';

  @override
  String get premiumAppearance => 'Premium izskats';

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
  String get connectGoogleDrive => 'Pievienot Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Izveidot dublējumu un ieslēgt automātisko dublēšanu';

  @override
  String get googleDriveError => 'Google Drive kļūda';

  @override
  String get googleDriveConnected => 'Google Drive pievienots';

  @override
  String get connectedAccount => 'Pievienotais konts';

  @override
  String get autoBackup => 'Automātiska dublēšana';

  @override
  String get backupNow => 'Dublēt tagad';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Saglabāt pašreizējo XLSX Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Atjaunot no Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importēt jaunāko XLSX no Google Drive';

  @override
  String get disconnectGoogleDrive => 'Atvienot Google Drive';

  @override
  String get turnsOffAutoBackup => 'Izslēdz automātisko dublēšanu šajā ierīcē';

  @override
  String get lastDriveWarning => 'Pēdējais Drive brīdinājums';

  @override
  String get dataManagement => 'Datu pārvaldība';

  @override
  String get exportContacts => 'Eksportēt kontaktus';

  @override
  String get importContacts => 'Importēt kontaktus';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Saglabāt XLSX lokālajā NetBase mapē';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importēt jaunāko XLSX no NetBase mapes';

  @override
  String get statistics => 'Statistika';

  @override
  String get totalContacts => 'Kontaktu kopā';

  @override
  String get favoriteContacts => 'Izlases kontakti';

  @override
  String get totalTags => 'Atzīmju kopā';

  @override
  String get about => 'Par lietotni';

  @override
  String get appVersion => 'Lietotnes versija';

  @override
  String get privacyPolicy => 'Privātuma politika';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Palīdzība un atbalsts';

  @override
  String get privacyPolicyBody =>
      'NetBase privātuma politika\n\n1. Datu vākšana\nNetBase saglabā jūsu kontaktinformāciju lokāli jūsu ierīcē. Mēs nevācam un nepārsūtām jūsu personas datus uz ārējiem serveriem.\n\n2. Datu glabāšana\nVisi kontaktu dati tiek glabāti lokāli SQLite datubāzē. Neobligātai dublēšanai Google Drive nepieciešama jūsu skaidra piekrišana.\n\n3. Atļaujas\nLietotne var pieprasīt atļaujas kontaktiem, krātuvei un kamerai, lai nodrošinātu pilnu funkcionalitāti.\n\n4. Trešo pušu pakalpojumi\nIntegrācija ar Google Drive nav obligāta un tai piemērojama Google privātuma politika.';

  @override
  String get helpAndSupportBody =>
      'NetBase palīdzība\n\nDarba sākšana:\n• Pieskarieties pogai +, lai pievienotu pirmo kontaktu\n• Izmantojiet atzīmes, lai kārtotu kontaktus pēc interesēm vai grupām\n• Pavelciet kontaktu pa kreisi, lai atzīmētu to kā izlases kontaktu\n• Pavelciet kontaktu pa labi, lai to dzēstu\n\nFunkcijas:\n• Meklējiet kontaktus pēc vārda, e-pasta vai tālruņa\n• Filtrējiet pēc kategorijām un atzīmēm\n• Tumšās un gaišās tēmas atbalsts\n• Lokāla datu glabāšana privātumam\n\nVajadzīga papildu palīdzība?\nRakstiet mums uz pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Atcelt';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Dzēst';

  @override
  String get close => 'Aizvērt';

  @override
  String get edit => 'Rediģēt';

  @override
  String get share => 'Kopīgot';

  @override
  String get save => 'Saglabāt';

  @override
  String get retry => 'Mēģināt vēlreiz';

  @override
  String get undo => 'Atsaukt';

  @override
  String get favorite => 'Izlasē';

  @override
  String get unfavorite => 'Noņemt no izlases';

  @override
  String get chooseFile => 'Izvēlēties failu';

  @override
  String get importLatest => 'Importēt jaunāko';

  @override
  String get export => 'Eksportēt';

  @override
  String get import => 'Importēt';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakti',
      one: '1 kontakts',
      zero: '0 kontaktu',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Meklēt kontaktus...';

  @override
  String get clearSearch => 'Notīrīt meklēšanu';

  @override
  String get showAllContacts => 'Rādīt visus kontaktus';

  @override
  String get showFavoritesOnly => 'Rādīt tikai izlasi';

  @override
  String get errorLoadingContacts => 'Kļūda, ielādējot kontaktus';

  @override
  String get noContactsFound => 'Kontakti nav atrasti';

  @override
  String get noContactsYet => 'Vēl nav kontaktu';

  @override
  String get tryAdjustingFilters => 'Mēģiniet pielāgot filtrus';

  @override
  String get addFirstContactToStart => 'Pievienojiet pirmo kontaktu, lai sāktu';

  @override
  String contactDeleted(Object name) {
    return '$name dzēsts';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name atjaunināts',
        'false': '$name veiksmīgi pievienots',
        'other': '$name saglabāts',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Neizdevās atjaunināt kontaktu: $error',
        'false': 'Neizdevās pievienot kontaktu: $error',
        'other': 'Neizdevās saglabāt kontaktu: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Pamatinformācija';

  @override
  String get contactInformation => 'Kontaktinformācija';

  @override
  String get socialMedia => 'Sociālie tīkli';

  @override
  String get noSocialLinksAdded => 'Nav pievienotas sociālo tīklu saites';

  @override
  String get addSocialLink => 'Pievienot sociālā tīkla saiti';

  @override
  String get editSocialLink => 'Rediģēt sociālā tīkla saiti';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Pielāgots platformas nosaukums';

  @override
  String get profileUrl => 'Profila URL';

  @override
  String get urlCannotBeEmpty => 'URL nedrīkst būt tukšs';

  @override
  String get other => 'Cits';

  @override
  String get workInformation => 'Darba informācija';

  @override
  String get organization => 'Organizācija';

  @override
  String get additionalInformation => 'Papildu informācija';

  @override
  String get addToFavorites => 'Pievienot izlasei';

  @override
  String get removeFromFavorites => 'Noņemt no izlases';

  @override
  String get addedToFavorites => 'Pievienots izlasei';

  @override
  String get removedFromFavorites => 'Noņemts no izlases';

  @override
  String get copiedToClipboard => 'Kopēts starpliktuvē';

  @override
  String get contactCopiedToClipboard => 'Kontakts kopēts starpliktuvē';

  @override
  String get firstName => 'Vārds';

  @override
  String get lastName => 'Uzvārds';

  @override
  String get phone => 'Tālrunis';

  @override
  String get email => 'E-pasts';

  @override
  String get address => 'Adrese';

  @override
  String get website => 'Tīmekļa vietne';

  @override
  String get company => 'Uzņēmums';

  @override
  String get jobTitle => 'Amats';

  @override
  String get category => 'Kategorija';

  @override
  String get categories => 'Kategorijas';

  @override
  String get notes => 'Piezīmes';

  @override
  String get saveContact => 'Saglabāt kontaktu';

  @override
  String get saveChanges => 'Saglabāt izmaiņas';

  @override
  String get savingContact => 'Saglabā kontaktu...';

  @override
  String get savingChanges => 'Saglabā izmaiņas...';

  @override
  String get firstNameRequired => 'Vārds ir obligāts';

  @override
  String get invalidEmail => 'Ievadiet derīgu e-pasta adresi';

  @override
  String get invalidWebsite => 'Ievadiet derīgu tīmekļa vietni';

  @override
  String get contactUpdated => 'Kontakts atjaunināts';

  @override
  String get contactSaved => 'Kontakts saglabāts';

  @override
  String get failedToSaveContact => 'Neizdevās saglabāt kontaktu';

  @override
  String get deleteContact => 'Dzēst kontaktu';

  @override
  String confirmDeleteContact(Object name) {
    return 'Vai tiešām vēlaties dzēst $name?';
  }

  @override
  String get searchTags => 'Meklēt atzīmes...';

  @override
  String get createTag => 'Izveidot atzīmi';

  @override
  String get editTag => 'Rediģēt atzīmi';

  @override
  String get tagName => 'Atzīmes nosaukums';

  @override
  String get enterTagName => 'Ievadiet atzīmes nosaukumu';

  @override
  String get tagNameRequired => 'Atzīmes nosaukums ir obligāts';

  @override
  String get tagNameTooLong =>
      'Atzīmes nosaukums nedrīkst pārsniegt 50 rakstzīmes';

  @override
  String get color => 'Krāsa';

  @override
  String get tagPreview => 'Atzīmes priekšskatījums';

  @override
  String get update => 'Atjaunināt';

  @override
  String tagCreated(Object name) {
    return 'Atzīme \"$name\" izveidota';
  }

  @override
  String tagUpdated(Object name) {
    return 'Atzīme \"$name\" atjaunināta';
  }

  @override
  String tagDeleted(Object name) {
    return 'Atzīme \"$name\" dzēsta';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Neizdevās izveidot atzīmi: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Neizdevās atjaunināt atzīmi: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Neizdevās dzēst atzīmi: $error';
  }

  @override
  String get deleteTag => 'Dzēst atzīmi';

  @override
  String confirmDeleteTag(Object name) {
    return 'Vai tiešām vēlaties dzēst \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakti',
      one: '1 kontakts',
    );
    return 'Šo atzīmi izmanto $_temp0. Tā tiks noņemta no visiem kontaktiem.';
  }

  @override
  String get noTagsYet => 'Vēl nav atzīmju';

  @override
  String get noTagsFound => 'Atzīmes nav atrastas';

  @override
  String get createFirstTag =>
      'Izveidojiet pirmo atzīmi, lai kārtotu kontaktus';

  @override
  String get tryDifferentSearch => 'Mēģiniet citu meklēšanas frāzi';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakti',
      one: '1 kontakts',
      zero: '0 kontaktu',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Meklēt vai izveidot atzīmes';

  @override
  String get selectedTags => 'Atlasītās atzīmes';

  @override
  String get availableTags => 'Pieejamās atzīmes';

  @override
  String createTagNamed(Object name) {
    return 'Izveidot \"$name\"';
  }

  @override
  String get categoryPersonal => 'Personīgi';

  @override
  String get categoryWork => 'Darbs';

  @override
  String get categoryFamily => 'Ģimene';

  @override
  String get categoryFriends => 'Draugi';

  @override
  String get categoryBusiness => 'Bizness';

  @override
  String get xlsxExportStylePremium => 'XLSX eksportēšanas stils (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standarta gaišais';

  @override
  String get xlsxStyleDarkMode => 'Tumšais režīms';

  @override
  String get xlsxStyleCorporateBlue => 'Korporatīvi zils';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragda zaļš';

  @override
  String get xlsxStyleMidnightPurple => 'Pusnakts violets';

  @override
  String get xlsxStyleOceanTeal => 'Okeāna zilzaļš';

  @override
  String get xlsxStyleRoseGold => 'Rozā zelts';

  @override
  String get exportContactsDialog =>
      'NetBase saglabās Excel failu (.xlsx) šeit:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nFailā ir lapas Contacts un Tags.';

  @override
  String get importContactsDialog =>
      'Importējiet jaunāko Excel failu (.xlsx) no lokālās NetBase mapes.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nVarat arī manuāli izvēlēties konkrētu XLSX failu.';

  @override
  String get exportingContacts => 'Eksportē kontaktus...';

  @override
  String get importingContacts => 'Importē kontaktus...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakti eksportēti uz $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Eksportēšana neizdevās: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Importēšana neizdevās: $error';
  }

  @override
  String get importResults => 'Importēšanas rezultāti';

  @override
  String totalContactsProcessed(int count) {
    return 'Apstrādāti kontakti: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Veiksmīgi importēti: $count';
  }

  @override
  String errors(int count) {
    return 'Kļūdas: $count';
  }

  @override
  String get errorDetails => 'Kļūdas informācija:';

  @override
  String andMoreErrors(int count) {
    return '... un vēl $count kļūdas';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importēšana pabeigta: importēti $success/$total kontakti';
  }
}
