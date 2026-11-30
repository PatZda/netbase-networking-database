// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Avaleht';

  @override
  String get addContact => 'Lisa kontakt';

  @override
  String get editContact => 'Muuda kontakti';

  @override
  String get tags => 'Sildid';

  @override
  String get settings => 'Seaded';

  @override
  String get appearance => 'Välimus';

  @override
  String get language => 'Keel';

  @override
  String get systemDefault => 'Süsteemi vaikeseade';

  @override
  String get followsDeviceLanguage => 'Kasutab seadme keelt';

  @override
  String get darkMode => 'Tume režiim';

  @override
  String get enabled => 'Sees';

  @override
  String get disabled => 'Väljas';

  @override
  String get xlsxExportStyle => 'XLSX-i ekspordistiil';

  @override
  String get premiumAppearance => 'Premium-välimus';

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
  String get connectGoogleDrive => 'Ühenda Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Loo varukoopia ja lülita automaatne varundamine sisse';

  @override
  String get googleDriveError => 'Google Drive\'i viga';

  @override
  String get googleDriveConnected => 'Google Drive on ühendatud';

  @override
  String get connectedAccount => 'Ühendatud konto';

  @override
  String get autoBackup => 'Automaatne varundamine';

  @override
  String get backupNow => 'Varunda kohe';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Salvesta praegune XLSX Google Drive\'i';

  @override
  String get restoreFromGoogleDrive => 'Taasta Google Drive\'ist';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Impordi uusim XLSX Google Drive\'ist';

  @override
  String get disconnectGoogleDrive => 'Katkesta Google Drive\'i ühendus';

  @override
  String get turnsOffAutoBackup =>
      'Lülitab selles seadmes automaatse varundamise välja';

  @override
  String get lastDriveWarning => 'Viimane Drive\'i hoiatus';

  @override
  String get dataManagement => 'Andmehaldus';

  @override
  String get exportContacts => 'Ekspordi kontaktid';

  @override
  String get importContacts => 'Impordi kontaktid';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Salvesta XLSX kohalikku NetBase\'i kausta';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Impordi uusim XLSX NetBase\'i kaustast';

  @override
  String get statistics => 'Statistika';

  @override
  String get totalContacts => 'Kontakte kokku';

  @override
  String get favoriteContacts => 'Lemmikkontaktid';

  @override
  String get totalTags => 'Silte kokku';

  @override
  String get about => 'Teave';

  @override
  String get appVersion => 'Rakenduse versioon';

  @override
  String get privacyPolicy => 'Privaatsuspoliitika';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Abi ja tugi';

  @override
  String get privacyPolicyBody =>
      'NetBase\'i privaatsuspoliitika\n\n1. Andmete kogumine\nNetBase salvestab teie kontaktandmed kohalikult teie seadmesse. Me ei kogu ega edasta teie isikuandmeid välistele serveritele.\n\n2. Andmete salvestamine\nKõik kontaktandmed salvestatakse kohalikult SQLite\'i andmebaasi. Valikuline Google Drive\'i varukoopia nõuab teie selget nõusolekut.\n\n3. Load\nRakendus võib küsida lube kontaktidele, salvestusruumile ja kaamerale, et pakkuda täielikku funktsionaalsust.\n\n4. Kolmandate osapoolte teenused\nGoogle Drive\'i integratsioon on valikuline ja sellele kehtib Google\'i privaatsuspoliitika.';

  @override
  String get helpAndSupportBody =>
      'NetBase\'i abi\n\nAlustamine:\n• Esimese kontakti lisamiseks puudutage nuppu +\n• Kasutage silte kontaktide korraldamiseks huvide või rühmade järgi\n• Kontakti lemmikuks märkimiseks pühkige vasakule\n• Kontakti kustutamiseks pühkige paremale\n\nFunktsioonid:\n• Otsige kontakte nime, e-posti või telefoni järgi\n• Filtreerige kategooriate ja siltide järgi\n• Tume ja hele teema\n• Kohalik andmesalvestus privaatsuse tagamiseks\n\nVajate veel abi?\nKirjutage meile aadressil pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Tühista';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Kustuta';

  @override
  String get close => 'Sulge';

  @override
  String get edit => 'Muuda';

  @override
  String get share => 'Jaga';

  @override
  String get save => 'Salvesta';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get undo => 'Võta tagasi';

  @override
  String get favorite => 'Lemmik';

  @override
  String get unfavorite => 'Eemalda lemmikutest';

  @override
  String get chooseFile => 'Vali fail';

  @override
  String get importLatest => 'Impordi uusim';

  @override
  String get export => 'Ekspordi';

  @override
  String get import => 'Impordi';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakti',
      one: '1 kontakt',
      zero: '0 kontakti',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Otsi kontakte...';

  @override
  String get clearSearch => 'Tühjenda otsing';

  @override
  String get showAllContacts => 'Kuva kõik kontaktid';

  @override
  String get showFavoritesOnly => 'Kuva ainult lemmikud';

  @override
  String get errorLoadingContacts => 'Kontaktide laadimisel tekkis viga';

  @override
  String get noContactsFound => 'Kontakte ei leitud';

  @override
  String get noContactsYet => 'Kontakte pole veel';

  @override
  String get tryAdjustingFilters => 'Proovige filtreid muuta';

  @override
  String get addFirstContactToStart => 'Alustamiseks lisage esimene kontakt';

  @override
  String contactDeleted(Object name) {
    return '$name kustutatud';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name uuendatud',
        'false': '$name edukalt lisatud',
        'other': '$name salvestatud',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kontakti ei saanud uuendada: $error',
        'false': 'Kontakti ei saanud lisada: $error',
        'other': 'Kontakti ei saanud salvestada: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Põhiandmed';

  @override
  String get contactInformation => 'Kontaktandmed';

  @override
  String get socialMedia => 'Sotsiaalmeedia';

  @override
  String get noSocialLinksAdded => 'Sotsiaalmeedia linke pole lisatud';

  @override
  String get addSocialLink => 'Lisa sotsiaalmeedia link';

  @override
  String get editSocialLink => 'Muuda sotsiaalmeedia linki';

  @override
  String get platform => 'Platvorm';

  @override
  String get customPlatformName => 'Kohandatud platvormi nimi';

  @override
  String get profileUrl => 'Profiili URL';

  @override
  String get urlCannotBeEmpty => 'URL ei tohi olla tühi';

  @override
  String get other => 'Muu';

  @override
  String get workInformation => 'Tööandmed';

  @override
  String get organization => 'Organisatsioon';

  @override
  String get additionalInformation => 'Lisateave';

  @override
  String get addToFavorites => 'Lisa lemmikutesse';

  @override
  String get removeFromFavorites => 'Eemalda lemmikutest';

  @override
  String get addedToFavorites => 'Lisatud lemmikutesse';

  @override
  String get removedFromFavorites => 'Eemaldatud lemmikutest';

  @override
  String get copiedToClipboard => 'Kopeeritud lõikelauale';

  @override
  String get contactCopiedToClipboard => 'Kontakt kopeeritud lõikelauale';

  @override
  String get firstName => 'Eesnimi';

  @override
  String get lastName => 'Perekonnanimi';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-post';

  @override
  String get address => 'Aadress';

  @override
  String get website => 'Veebisait';

  @override
  String get company => 'Ettevõte';

  @override
  String get jobTitle => 'Ametinimetus';

  @override
  String get category => 'Kategooria';

  @override
  String get categories => 'Kategooriad';

  @override
  String get notes => 'Märkmed';

  @override
  String get saveContact => 'Salvesta kontakt';

  @override
  String get saveChanges => 'Salvesta muudatused';

  @override
  String get savingContact => 'Kontakti salvestamine...';

  @override
  String get savingChanges => 'Muudatuste salvestamine...';

  @override
  String get firstNameRequired => 'Eesnimi on kohustuslik';

  @override
  String get invalidEmail => 'Sisestage kehtiv e-posti aadress';

  @override
  String get invalidWebsite => 'Sisestage kehtiv veebisait';

  @override
  String get contactUpdated => 'Kontakt uuendatud';

  @override
  String get contactSaved => 'Kontakt salvestatud';

  @override
  String get failedToSaveContact => 'Kontakti ei saanud salvestada';

  @override
  String get deleteContact => 'Kustuta kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Kas soovite kindlasti kustutada kontakti $name?';
  }

  @override
  String get searchTags => 'Otsi silte...';

  @override
  String get createTag => 'Loo silt';

  @override
  String get editTag => 'Muuda silti';

  @override
  String get tagName => 'Sildi nimi';

  @override
  String get enterTagName => 'Sisestage sildi nimi';

  @override
  String get tagNameRequired => 'Sildi nimi on kohustuslik';

  @override
  String get tagNameTooLong => 'Sildi nimi võib olla kuni 50 märki';

  @override
  String get color => 'Värv';

  @override
  String get tagPreview => 'Sildi eelvaade';

  @override
  String get update => 'Uuenda';

  @override
  String tagCreated(Object name) {
    return 'Silt \"$name\" loodud';
  }

  @override
  String tagUpdated(Object name) {
    return 'Silt \"$name\" uuendatud';
  }

  @override
  String tagDeleted(Object name) {
    return 'Silt \"$name\" kustutatud';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Silti ei saanud luua: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Silti ei saanud uuendada: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Silti ei saanud kustutada: $error';
  }

  @override
  String get deleteTag => 'Kustuta silt';

  @override
  String confirmDeleteTag(Object name) {
    return 'Kas soovite kindlasti kustutada sildi \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakti',
      one: '1 kontakt',
    );
    return 'Seda silti kasutab $_temp0. See eemaldatakse kõigilt kontaktidelt.';
  }

  @override
  String get noTagsYet => 'Silte pole veel';

  @override
  String get noTagsFound => 'Silte ei leitud';

  @override
  String get createFirstTag => 'Looge esimene silt kontaktide korraldamiseks';

  @override
  String get tryDifferentSearch => 'Proovige teist otsingusõna';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakti',
      one: '1 kontakt',
      zero: '0 kontakti',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Otsi või loo silte';

  @override
  String get selectedTags => 'Valitud sildid';

  @override
  String get availableTags => 'Saadaolevad sildid';

  @override
  String createTagNamed(Object name) {
    return 'Loo \"$name\"';
  }

  @override
  String get categoryPersonal => 'Isiklik';

  @override
  String get categoryWork => 'Töö';

  @override
  String get categoryFamily => 'Pere';

  @override
  String get categoryFriends => 'Sõbrad';

  @override
  String get categoryBusiness => 'Äri';

  @override
  String get xlsxExportStylePremium => 'XLSX-i ekspordistiil (premium)';

  @override
  String get xlsxStyleStandardLight => 'Tavaline hele';

  @override
  String get xlsxStyleDarkMode => 'Tume režiim';

  @override
  String get xlsxStyleCorporateBlue => 'Ettevõtte sinine';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdroheline';

  @override
  String get xlsxStyleMidnightPurple => 'Kesköö lilla';

  @override
  String get xlsxStyleOceanTeal => 'Ookeani sinakasroheline';

  @override
  String get xlsxStyleRoseGold => 'Roosakuld';

  @override
  String get exportContactsDialog =>
      'NetBase salvestab Exceli faili (.xlsx) asukohta:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nFail sisaldab töölehti Contacts ja Tags.';

  @override
  String get importContactsDialog =>
      'Importige uusim Exceli fail (.xlsx) kohalikust NetBase\'i kaustast.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nVõite valida ka konkreetse XLSX-faili käsitsi.';

  @override
  String get exportingContacts => 'Kontaktide eksportimine...';

  @override
  String get importingContacts => 'Kontaktide importimine...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontaktid eksporditud asukohta $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Eksportimine ebaõnnestus: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Importimine ebaõnnestus: $error';
  }

  @override
  String get importResults => 'Importimise tulemused';

  @override
  String totalContactsProcessed(int count) {
    return 'Töödeldud kontakte: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Edukalt imporditud: $count';
  }

  @override
  String errors(int count) {
    return 'Vead: $count';
  }

  @override
  String get errorDetails => 'Vea üksikasjad:';

  @override
  String andMoreErrors(int count) {
    return '... ja veel $count viga';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importimine lõpetatud: imporditud $success/$total kontakti';
  }
}
