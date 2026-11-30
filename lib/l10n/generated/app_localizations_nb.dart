// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Hjem';

  @override
  String get addContact => 'Legg til kontakt';

  @override
  String get editContact => 'Rediger kontakt';

  @override
  String get tags => 'Etiketter';

  @override
  String get settings => 'Innstillinger';

  @override
  String get appearance => 'Utseende';

  @override
  String get language => 'Språk';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get followsDeviceLanguage => 'Bruker språket på enheten';

  @override
  String get darkMode => 'Mørk modus';

  @override
  String get enabled => 'Aktivert';

  @override
  String get disabled => 'Deaktivert';

  @override
  String get xlsxExportStyle => 'XLSX-eksportstil';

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
  String get connectGoogleDrive => 'Koble til Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Opprett sikkerhetskopi og aktiver automatisk backup';

  @override
  String get googleDriveError => 'Google Drive-feil';

  @override
  String get googleDriveConnected => 'Google Drive tilkoblet';

  @override
  String get connectedAccount => 'Tilkoblet konto';

  @override
  String get autoBackup => 'Automatisk backup';

  @override
  String get backupNow => 'Sikkerhetskopier nå';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Lagre gjeldende XLSX i Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Gjenopprett fra Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importer nyeste XLSX fra Google Drive';

  @override
  String get disconnectGoogleDrive => 'Koble fra Google Drive';

  @override
  String get turnsOffAutoBackup => 'Slår av automatisk backup på denne enheten';

  @override
  String get lastDriveWarning => 'Siste Drive-advarsel';

  @override
  String get dataManagement => 'Databehandling';

  @override
  String get exportContacts => 'Eksporter kontakter';

  @override
  String get importContacts => 'Importer kontakter';

  @override
  String get saveXlsxToLocalNetBaseFolder => 'Lagre XLSX i lokal NetBase-mappe';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importer nyeste XLSX fra NetBase-mappen';

  @override
  String get statistics => 'Statistikk';

  @override
  String get totalContacts => 'Kontakter totalt';

  @override
  String get favoriteContacts => 'Favorittkontakter';

  @override
  String get totalTags => 'Etiketter totalt';

  @override
  String get about => 'Om';

  @override
  String get appVersion => 'Appversjon';

  @override
  String get privacyPolicy => 'Personvernerklæring';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Hjelp og støtte';

  @override
  String get privacyPolicyBody =>
      'NetBase personvernerklæring\n\n1. Datainnsamling\nNetBase lagrer kontaktinformasjonen din lokalt på enheten. Vi samler ikke inn eller sender personopplysningene dine til eksterne servere.\n\n2. Datalagring\nAlle kontaktdata lagres lokalt i en SQLite-database. Valgfri sikkerhetskopi til Google Drive krever ditt uttrykkelige samtykke.\n\n3. Tillatelser\nAppen kan be om tillatelser til kontakter, lagring og kamera for å gi full funksjonalitet.\n\n4. Tredjepartstjenester\nIntegrasjonen med Google Drive er valgfri og følger Googles personvernerklæring.';

  @override
  String get helpAndSupportBody =>
      'NetBase-hjelp\n\nKom i gang:\n• Trykk på +-knappen for å legge til din første kontakt\n• Bruk etiketter for å organisere kontakter etter interesser eller grupper\n• Sveip til venstre på en kontakt for å merke den som favoritt\n• Sveip til høyre på en kontakt for å slette den\n\nFunksjoner:\n• Søk i kontakter etter navn, e-post eller telefon\n• Filtrer etter kategorier og etiketter\n• Støtte for mørkt og lyst tema\n• Lokal datalagring for bedre personvern\n\nTrenger du mer hjelp?\nKontakt oss på pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Avbryt';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Slett';

  @override
  String get close => 'Lukk';

  @override
  String get edit => 'Rediger';

  @override
  String get share => 'Del';

  @override
  String get save => 'Lagre';

  @override
  String get retry => 'Prøv igjen';

  @override
  String get undo => 'Angre';

  @override
  String get favorite => 'Favoritt';

  @override
  String get unfavorite => 'Fjern fra favoritter';

  @override
  String get chooseFile => 'Velg fil';

  @override
  String get importLatest => 'Importer nyeste';

  @override
  String get export => 'Eksporter';

  @override
  String get import => 'Importer';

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
  String get searchContacts => 'Søk i kontakter...';

  @override
  String get clearSearch => 'Tøm søk';

  @override
  String get showAllContacts => 'Vis alle kontakter';

  @override
  String get showFavoritesOnly => 'Vis bare favoritter';

  @override
  String get errorLoadingContacts => 'Feil ved lasting av kontakter';

  @override
  String get noContactsFound => 'Ingen kontakter funnet';

  @override
  String get noContactsYet => 'Ingen kontakter ennå';

  @override
  String get tryAdjustingFilters => 'Prøv å justere filtrene';

  @override
  String get addFirstContactToStart =>
      'Legg til din første kontakt for å komme i gang';

  @override
  String contactDeleted(Object name) {
    return '$name slettet';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name oppdatert',
        'false': '$name lagt til',
        'other': '$name lagret',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kunne ikke oppdatere kontakt: $error',
        'false': 'Kunne ikke legge til kontakt: $error',
        'other': 'Kunne ikke lagre kontakt: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Grunnleggende informasjon';

  @override
  String get contactInformation => 'Kontaktinformasjon';

  @override
  String get socialMedia => 'Sosiale medier';

  @override
  String get noSocialLinksAdded =>
      'Ingen lenker til sosiale medier er lagt til';

  @override
  String get addSocialLink => 'Legg til lenke til sosiale medier';

  @override
  String get editSocialLink => 'Rediger lenke til sosiale medier';

  @override
  String get platform => 'Plattform';

  @override
  String get customPlatformName => 'Egendefinert plattformnavn';

  @override
  String get profileUrl => 'Profil-URL';

  @override
  String get urlCannotBeEmpty => 'URL kan ikke være tom';

  @override
  String get other => 'Annet';

  @override
  String get workInformation => 'Jobbinformasjon';

  @override
  String get organization => 'Organisasjon';

  @override
  String get additionalInformation => 'Tilleggsinformasjon';

  @override
  String get addToFavorites => 'Legg til i favoritter';

  @override
  String get removeFromFavorites => 'Fjern fra favoritter';

  @override
  String get addedToFavorites => 'Lagt til i favoritter';

  @override
  String get removedFromFavorites => 'Fjernet fra favoritter';

  @override
  String get copiedToClipboard => 'Kopiert til utklippstavlen';

  @override
  String get contactCopiedToClipboard => 'Kontakt kopiert til utklippstavlen';

  @override
  String get firstName => 'Fornavn';

  @override
  String get lastName => 'Etternavn';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-post';

  @override
  String get address => 'Adresse';

  @override
  String get website => 'Nettsted';

  @override
  String get company => 'Firma';

  @override
  String get jobTitle => 'Stilling';

  @override
  String get category => 'Kategori';

  @override
  String get categories => 'Kategorier';

  @override
  String get notes => 'Notater';

  @override
  String get saveContact => 'Lagre kontakt';

  @override
  String get saveChanges => 'Lagre endringer';

  @override
  String get savingContact => 'Lagrer kontakt...';

  @override
  String get savingChanges => 'Lagrer endringer...';

  @override
  String get firstNameRequired => 'Fornavn er påkrevd';

  @override
  String get invalidEmail => 'Skriv inn en gyldig e-postadresse';

  @override
  String get invalidWebsite => 'Skriv inn et gyldig nettsted';

  @override
  String get contactUpdated => 'Kontakt oppdatert';

  @override
  String get contactSaved => 'Kontakt lagret';

  @override
  String get failedToSaveContact => 'Kunne ikke lagre kontakt';

  @override
  String get deleteContact => 'Slett kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Er du sikker på at du vil slette $name?';
  }

  @override
  String get searchTags => 'Søk etter etiketter...';

  @override
  String get createTag => 'Opprett etikett';

  @override
  String get editTag => 'Rediger etikett';

  @override
  String get tagName => 'Etikettnavn';

  @override
  String get enterTagName => 'Skriv inn etikettnavn';

  @override
  String get tagNameRequired => 'Etikettnavn er påkrevd';

  @override
  String get tagNameTooLong => 'Etikettnavn kan være maks 50 tegn';

  @override
  String get color => 'Farge';

  @override
  String get tagPreview => 'Forhåndsvisning av etikett';

  @override
  String get update => 'Oppdater';

  @override
  String tagCreated(Object name) {
    return 'Etiketten \"$name\" ble opprettet';
  }

  @override
  String tagUpdated(Object name) {
    return 'Etiketten \"$name\" ble oppdatert';
  }

  @override
  String tagDeleted(Object name) {
    return 'Etiketten \"$name\" ble slettet';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Kunne ikke opprette etikett: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Kunne ikke oppdatere etikett: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Kunne ikke slette etikett: $error';
  }

  @override
  String get deleteTag => 'Slett etikett';

  @override
  String confirmDeleteTag(Object name) {
    return 'Er du sikker på at du vil slette \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakter',
      one: '1 kontakt',
    );
    return 'Denne etiketten brukes av $_temp0. Den fjernes fra alle kontakter.';
  }

  @override
  String get noTagsYet => 'Ingen etiketter ennå';

  @override
  String get noTagsFound => 'Ingen etiketter funnet';

  @override
  String get createFirstTag =>
      'Opprett din første etikett for å organisere kontakter';

  @override
  String get tryDifferentSearch => 'Prøv et annet søkeord';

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
  String get searchOrCreateTags => 'Søk eller opprett etiketter';

  @override
  String get selectedTags => 'Valgte etiketter';

  @override
  String get availableTags => 'Tilgjengelige etiketter';

  @override
  String createTagNamed(Object name) {
    return 'Opprett \"$name\"';
  }

  @override
  String get categoryPersonal => 'Personlig';

  @override
  String get categoryWork => 'Jobb';

  @override
  String get categoryFamily => 'Familie';

  @override
  String get categoryFriends => 'Venner';

  @override
  String get categoryBusiness => 'Forretning';

  @override
  String get xlsxExportStylePremium => 'XLSX-eksportstil (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standard lys';

  @override
  String get xlsxStyleDarkMode => 'Mørk modus';

  @override
  String get xlsxStyleCorporateBlue => 'Bedriftsblå';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdgrønn';

  @override
  String get xlsxStyleMidnightPurple => 'Midnattslilla';

  @override
  String get xlsxStyleOceanTeal => 'Havteal';

  @override
  String get xlsxStyleRoseGold => 'Roségull';

  @override
  String get exportContactsDialog =>
      'NetBase lagrer en Excel-fil (.xlsx) til:\n\nAndroid: Downloads/NetBase\niPhone: Filer > På min iPhone > NetBase > NetBase\n\nFilen inneholder arkene Contacts og Tags.';

  @override
  String get importContactsDialog =>
      'Importer den nyeste Excel-filen (.xlsx) fra den lokale NetBase-mappen.\n\nAndroid: Downloads/NetBase\niPhone: Filer > På min iPhone > NetBase > NetBase\n\nDu kan også velge en bestemt XLSX-fil manuelt.';

  @override
  String get exportingContacts => 'Eksporterer kontakter...';

  @override
  String get importingContacts => 'Importerer kontakter...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakter eksportert til $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Eksport mislyktes: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import mislyktes: $error';
  }

  @override
  String get importResults => 'Importresultater';

  @override
  String totalContactsProcessed(int count) {
    return 'Behandlede kontakter: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Importert: $count';
  }

  @override
  String errors(int count) {
    return 'Feil: $count';
  }

  @override
  String get errorDetails => 'Feildetaljer:';

  @override
  String andMoreErrors(int count) {
    return '... og $count flere feil';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import fullført: $success/$total kontakter importert';
  }
}
