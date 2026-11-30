// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Home';

  @override
  String get addContact => 'Contact toevoegen';

  @override
  String get editContact => 'Contact bewerken';

  @override
  String get tags => 'Labels';

  @override
  String get settings => 'Instellingen';

  @override
  String get appearance => 'Weergave';

  @override
  String get language => 'Taal';

  @override
  String get systemDefault => 'Systeemstandaard';

  @override
  String get followsDeviceLanguage => 'Gebruikt de taal van je apparaat';

  @override
  String get darkMode => 'Donkere modus';

  @override
  String get enabled => 'Ingeschakeld';

  @override
  String get disabled => 'Uitgeschakeld';

  @override
  String get xlsxExportStyle => 'XLSX-exportstijl';

  @override
  String get premiumAppearance => 'Premiumweergave';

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
  String get connectGoogleDrive => 'Google Drive koppelen';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Back-upbestand maken en automatische back-up inschakelen';

  @override
  String get googleDriveError => 'Google Drive-fout';

  @override
  String get googleDriveConnected => 'Google Drive gekoppeld';

  @override
  String get connectedAccount => 'Gekoppeld account';

  @override
  String get autoBackup => 'Automatische back-up';

  @override
  String get backupNow => 'Nu back-up maken';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Huidige XLSX opslaan in Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Herstellen vanuit Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Nieuwste XLSX uit Google Drive importeren';

  @override
  String get disconnectGoogleDrive => 'Google Drive loskoppelen';

  @override
  String get turnsOffAutoBackup =>
      'Schakelt automatische back-up uit op dit apparaat';

  @override
  String get lastDriveWarning => 'Laatste Drive-waarschuwing';

  @override
  String get dataManagement => 'Gegevensbeheer';

  @override
  String get exportContacts => 'Contacten exporteren';

  @override
  String get importContacts => 'Contacten importeren';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'XLSX opslaan in lokale NetBase-map';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Nieuwste XLSX uit de NetBase-map importeren';

  @override
  String get statistics => 'Statistieken';

  @override
  String get totalContacts => 'Totaal aantal contacten';

  @override
  String get favoriteContacts => 'Favoriete contacten';

  @override
  String get totalTags => 'Totaal aantal labels';

  @override
  String get about => 'Over';

  @override
  String get appVersion => 'App-versie';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Hulp en ondersteuning';

  @override
  String get privacyPolicyBody =>
      'Privacybeleid van NetBase\n\n1. Gegevensverzameling\nNetBase bewaart je contactgegevens lokaal op je apparaat. We verzamelen of verzenden je persoonlijke gegevens niet naar externe servers.\n\n2. Gegevensopslag\nAlle contactgegevens worden lokaal opgeslagen in een SQLite-database. De optionele back-up naar Google Drive vereist je uitdrukkelijke toestemming.\n\n3. Machtigingen\nDe app kan machtigingen vragen voor contacten, opslag en camera om alle functies te kunnen bieden.\n\n4. Diensten van derden\nDe integratie met Google Drive is optioneel en valt onder het privacybeleid van Google.';

  @override
  String get helpAndSupportBody =>
      'NetBase-hulp\n\nAan de slag:\n• Tik op de +-knop om je eerste contact toe te voegen\n• Gebruik labels om contacten te ordenen op interesse of groep\n• Veeg een contact naar links om het als favoriet te markeren\n• Veeg een contact naar rechts om het te verwijderen\n\nFuncties:\n• Zoek contacten op naam, e-mail of telefoonnummer\n• Filter op categorieën en labels\n• Ondersteuning voor donker en licht thema\n• Lokale gegevensopslag voor privacy\n\nMeer hulp nodig?\nNeem contact met ons op via pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Annuleren';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Verwijderen';

  @override
  String get close => 'Sluiten';

  @override
  String get edit => 'Bewerken';

  @override
  String get share => 'Delen';

  @override
  String get save => 'Opslaan';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get favorite => 'Favoriet';

  @override
  String get unfavorite => 'Uit favorieten verwijderen';

  @override
  String get chooseFile => 'Bestand kiezen';

  @override
  String get importLatest => 'Nieuwste importeren';

  @override
  String get export => 'Exporteren';

  @override
  String get import => 'Importeren';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacten',
      one: '1 contact',
      zero: '0 contacten',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Contacten zoeken...';

  @override
  String get clearSearch => 'Zoekopdracht wissen';

  @override
  String get showAllContacts => 'Alle contacten tonen';

  @override
  String get showFavoritesOnly => 'Alleen favorieten tonen';

  @override
  String get errorLoadingContacts => 'Fout bij laden van contacten';

  @override
  String get noContactsFound => 'Geen contacten gevonden';

  @override
  String get noContactsYet => 'Nog geen contacten';

  @override
  String get tryAdjustingFilters => 'Probeer je filters aan te passen';

  @override
  String get addFirstContactToStart =>
      'Voeg je eerste contact toe om te beginnen';

  @override
  String contactDeleted(Object name) {
    return '$name verwijderd';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name bijgewerkt',
        'false': '$name succesvol toegevoegd',
        'other': '$name opgeslagen',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Contact kon niet worden bijgewerkt: $error',
        'false': 'Contact kon niet worden toegevoegd: $error',
        'other': 'Contact kon niet worden opgeslagen: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Basisinformatie';

  @override
  String get contactInformation => 'Contactgegevens';

  @override
  String get socialMedia => 'Sociale media';

  @override
  String get noSocialLinksAdded => 'Geen socialmedia-links toegevoegd';

  @override
  String get addSocialLink => 'Socialmedia-link toevoegen';

  @override
  String get editSocialLink => 'Socialmedia-link bewerken';

  @override
  String get platform => 'Platform';

  @override
  String get customPlatformName => 'Aangepaste platformnaam';

  @override
  String get profileUrl => 'Profiel-URL';

  @override
  String get urlCannotBeEmpty => 'URL mag niet leeg zijn';

  @override
  String get other => 'Overig';

  @override
  String get workInformation => 'Werkgegevens';

  @override
  String get organization => 'Organisatie';

  @override
  String get additionalInformation => 'Aanvullende informatie';

  @override
  String get addToFavorites => 'Toevoegen aan favorieten';

  @override
  String get removeFromFavorites => 'Verwijderen uit favorieten';

  @override
  String get addedToFavorites => 'Toegevoegd aan favorieten';

  @override
  String get removedFromFavorites => 'Verwijderd uit favorieten';

  @override
  String get copiedToClipboard => 'Gekopieerd naar klembord';

  @override
  String get contactCopiedToClipboard => 'Contact gekopieerd naar klembord';

  @override
  String get firstName => 'Voornaam';

  @override
  String get lastName => 'Achternaam';

  @override
  String get phone => 'Telefoon';

  @override
  String get email => 'E-mail';

  @override
  String get address => 'Adres';

  @override
  String get website => 'Website';

  @override
  String get company => 'Bedrijf';

  @override
  String get jobTitle => 'Functie';

  @override
  String get category => 'Categorie';

  @override
  String get categories => 'Categorieën';

  @override
  String get notes => 'Notities';

  @override
  String get saveContact => 'Contact opslaan';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get savingContact => 'Contact wordt opgeslagen...';

  @override
  String get savingChanges => 'Wijzigingen worden opgeslagen...';

  @override
  String get firstNameRequired => 'Voornaam is verplicht';

  @override
  String get invalidEmail => 'Voer een geldig e-mailadres in';

  @override
  String get invalidWebsite => 'Voer een geldige website in';

  @override
  String get contactUpdated => 'Contact bijgewerkt';

  @override
  String get contactSaved => 'Contact opgeslagen';

  @override
  String get failedToSaveContact => 'Contact kon niet worden opgeslagen';

  @override
  String get deleteContact => 'Contact verwijderen';

  @override
  String confirmDeleteContact(Object name) {
    return 'Weet je zeker dat je $name wilt verwijderen?';
  }

  @override
  String get searchTags => 'Labels zoeken...';

  @override
  String get createTag => 'Label maken';

  @override
  String get editTag => 'Label bewerken';

  @override
  String get tagName => 'Labelnaam';

  @override
  String get enterTagName => 'Voer labelnaam in';

  @override
  String get tagNameRequired => 'Labelnaam is verplicht';

  @override
  String get tagNameTooLong => 'Labelnaam mag maximaal 50 tekens bevatten';

  @override
  String get color => 'Kleur';

  @override
  String get tagPreview => 'Labelvoorbeeld';

  @override
  String get update => 'Bijwerken';

  @override
  String tagCreated(Object name) {
    return 'Label \"$name\" gemaakt';
  }

  @override
  String tagUpdated(Object name) {
    return 'Label \"$name\" bijgewerkt';
  }

  @override
  String tagDeleted(Object name) {
    return 'Label \"$name\" verwijderd';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Label kon niet worden gemaakt: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Label kon niet worden bijgewerkt: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Label kon niet worden verwijderd: $error';
  }

  @override
  String get deleteTag => 'Label verwijderen';

  @override
  String confirmDeleteTag(Object name) {
    return 'Weet je zeker dat je \"$name\" wilt verwijderen?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacten',
      one: '1 contact',
    );
    return 'Dit label wordt gebruikt door $_temp0. Het wordt uit alle contacten verwijderd.';
  }

  @override
  String get noTagsYet => 'Nog geen labels';

  @override
  String get noTagsFound => 'Geen labels gevonden';

  @override
  String get createFirstTag => 'Maak je eerste label om contacten te ordenen';

  @override
  String get tryDifferentSearch => 'Probeer een andere zoekterm';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacten',
      one: '1 contact',
      zero: '0 contacten',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Labels zoeken of maken';

  @override
  String get selectedTags => 'Geselecteerde labels';

  @override
  String get availableTags => 'Beschikbare labels';

  @override
  String createTagNamed(Object name) {
    return '\"$name\" maken';
  }

  @override
  String get categoryPersonal => 'Persoonlijk';

  @override
  String get categoryWork => 'Werk';

  @override
  String get categoryFamily => 'Familie';

  @override
  String get categoryFriends => 'Vrienden';

  @override
  String get categoryBusiness => 'Zakelijk';

  @override
  String get xlsxExportStylePremium => 'XLSX-exportstijl (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standaard licht';

  @override
  String get xlsxStyleDarkMode => 'Donkere modus';

  @override
  String get xlsxStyleCorporateBlue => 'Zakelijk blauw';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdgroen';

  @override
  String get xlsxStyleMidnightPurple => 'Middernachtpaars';

  @override
  String get xlsxStyleOceanTeal => 'Oceaan-teal';

  @override
  String get xlsxStyleRoseGold => 'Roségoud';

  @override
  String get exportContactsDialog =>
      'NetBase slaat een Excel-bestand (.xlsx) op in:\n\nAndroid: Downloads/NetBase\niPhone: Bestanden > Op mijn iPhone > NetBase > NetBase\n\nHet bestand bevat de werkbladen Contacts en Tags.';

  @override
  String get importContactsDialog =>
      'Importeer het nieuwste Excel-bestand (.xlsx) uit de lokale NetBase-map.\n\nAndroid: Downloads/NetBase\niPhone: Bestanden > Op mijn iPhone > NetBase > NetBase\n\nJe kunt ook handmatig een specifiek XLSX-bestand kiezen.';

  @override
  String get exportingContacts => 'Contacten worden geëxporteerd...';

  @override
  String get importingContacts => 'Contacten worden geïmporteerd...';

  @override
  String contactsExportedTo(Object path) {
    return 'Contacten geëxporteerd naar $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Exporteren mislukt: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Importeren mislukt: $error';
  }

  @override
  String get importResults => 'Importresultaten';

  @override
  String totalContactsProcessed(int count) {
    return 'Verwerkte contacten: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Succesvol geïmporteerd: $count';
  }

  @override
  String errors(int count) {
    return 'Fouten: $count';
  }

  @override
  String get errorDetails => 'Foutdetails:';

  @override
  String andMoreErrors(int count) {
    return '... en nog $count fouten';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import voltooid: $success/$total contacten geïmporteerd';
  }
}
