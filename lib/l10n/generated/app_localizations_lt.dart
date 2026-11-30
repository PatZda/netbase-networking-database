// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Pradžia';

  @override
  String get addContact => 'Pridėti kontaktą';

  @override
  String get editContact => 'Redaguoti kontaktą';

  @override
  String get tags => 'Žymos';

  @override
  String get settings => 'Nustatymai';

  @override
  String get appearance => 'Išvaizda';

  @override
  String get language => 'Kalba';

  @override
  String get systemDefault => 'Sistemos numatytoji';

  @override
  String get followsDeviceLanguage => 'Naudoja įrenginio kalbą';

  @override
  String get darkMode => 'Tamsus režimas';

  @override
  String get enabled => 'Įjungta';

  @override
  String get disabled => 'Išjungta';

  @override
  String get xlsxExportStyle => 'XLSX eksportavimo stilius';

  @override
  String get premiumAppearance => 'Premium išvaizda';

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
  String get connectGoogleDrive => 'Prijungti Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Sukurti atsarginę kopiją ir įjungti automatinį kopijavimą';

  @override
  String get googleDriveError => 'Google Drive klaida';

  @override
  String get googleDriveConnected => 'Google Drive prijungtas';

  @override
  String get connectedAccount => 'Prijungta paskyra';

  @override
  String get autoBackup => 'Automatinė atsarginė kopija';

  @override
  String get backupNow => 'Kurti kopiją dabar';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Išsaugoti dabartinį XLSX į Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Atkurti iš Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importuoti naujausią XLSX iš Google Drive';

  @override
  String get disconnectGoogleDrive => 'Atjungti Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Išjungia automatinį kopijavimą šiame įrenginyje';

  @override
  String get lastDriveWarning => 'Paskutinis Drive įspėjimas';

  @override
  String get dataManagement => 'Duomenų valdymas';

  @override
  String get exportContacts => 'Eksportuoti kontaktus';

  @override
  String get importContacts => 'Importuoti kontaktus';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Išsaugoti XLSX vietiniame NetBase aplanke';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importuoti naujausią XLSX iš NetBase aplanko';

  @override
  String get statistics => 'Statistika';

  @override
  String get totalContacts => 'Kontaktų iš viso';

  @override
  String get favoriteContacts => 'Mėgstami kontaktai';

  @override
  String get totalTags => 'Žymų iš viso';

  @override
  String get about => 'Apie';

  @override
  String get appVersion => 'Programos versija';

  @override
  String get privacyPolicy => 'Privatumo politika';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Pagalba ir palaikymas';

  @override
  String get privacyPolicyBody =>
      'NetBase privatumo politika\n\n1. Duomenų rinkimas\nNetBase jūsų kontaktų informaciją saugo vietoje, jūsų įrenginyje. Mes nerenkame ir nesiunčiame jūsų asmens duomenų į išorinius serverius.\n\n2. Duomenų saugojimas\nVisi kontaktų duomenys saugomi vietoje SQLite duomenų bazėje. Pasirenkama atsarginė kopija Google Drive reikalauja jūsų aiškaus sutikimo.\n\n3. Leidimai\nPrograma gali prašyti leidimų kontaktams, saugyklai ir kamerai, kad galėtų suteikti visas funkcijas.\n\n4. Trečiųjų šalių paslaugos\nIntegracija su Google Drive yra neprivaloma ir jai taikoma Google privatumo politika.';

  @override
  String get helpAndSupportBody =>
      'NetBase pagalba\n\nPradžia:\n• Bakstelėkite mygtuką +, kad pridėtumėte pirmą kontaktą\n• Naudokite žymas kontaktams pagal interesus ar grupes tvarkyti\n• Braukite kontaktą kairėn, kad pažymėtumėte kaip mėgstamą\n• Braukite kontaktą dešinėn, kad ištrintumėte\n\nFunkcijos:\n• Kontaktų paieška pagal vardą, el. paštą arba telefoną\n• Filtravimas pagal kategorijas ir žymas\n• Tamsios ir šviesios temos palaikymas\n• Vietinis duomenų saugojimas privatumui užtikrinti\n\nReikia daugiau pagalbos?\nParašykite mums adresu pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Ištrinti';

  @override
  String get close => 'Uždaryti';

  @override
  String get edit => 'Redaguoti';

  @override
  String get share => 'Bendrinti';

  @override
  String get save => 'Išsaugoti';

  @override
  String get retry => 'Bandyti dar kartą';

  @override
  String get undo => 'Anuliuoti';

  @override
  String get favorite => 'Mėgstamas';

  @override
  String get unfavorite => 'Pašalinti iš mėgstamų';

  @override
  String get chooseFile => 'Pasirinkti failą';

  @override
  String get importLatest => 'Importuoti naujausią';

  @override
  String get export => 'Eksportuoti';

  @override
  String get import => 'Importuoti';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktų',
      few: '$count kontaktai',
      one: '1 kontaktas',
      zero: '0 kontaktų',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Ieškoti kontaktų...';

  @override
  String get clearSearch => 'Išvalyti paiešką';

  @override
  String get showAllContacts => 'Rodyti visus kontaktus';

  @override
  String get showFavoritesOnly => 'Rodyti tik mėgstamus';

  @override
  String get errorLoadingContacts => 'Klaida įkeliant kontaktus';

  @override
  String get noContactsFound => 'Kontaktų nerasta';

  @override
  String get noContactsYet => 'Kontaktų dar nėra';

  @override
  String get tryAdjustingFilters => 'Pabandykite pakeisti filtrus';

  @override
  String get addFirstContactToStart =>
      'Pridėkite pirmą kontaktą, kad pradėtumėte';

  @override
  String contactDeleted(Object name) {
    return '$name ištrintas';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name atnaujintas',
        'false': '$name sėkmingai pridėtas',
        'other': '$name išsaugotas',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Nepavyko atnaujinti kontakto: $error',
        'false': 'Nepavyko pridėti kontakto: $error',
        'other': 'Nepavyko išsaugoti kontakto: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Pagrindinė informacija';

  @override
  String get contactInformation => 'Kontaktinė informacija';

  @override
  String get socialMedia => 'Socialiniai tinklai';

  @override
  String get noSocialLinksAdded => 'Socialinių nuorodų nepridėta';

  @override
  String get addSocialLink => 'Pridėti socialinio tinklo nuorodą';

  @override
  String get editSocialLink => 'Redaguoti socialinio tinklo nuorodą';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Pasirinktinis platformos pavadinimas';

  @override
  String get profileUrl => 'Profilio URL';

  @override
  String get urlCannotBeEmpty => 'URL negali būti tuščias';

  @override
  String get other => 'Kita';

  @override
  String get workInformation => 'Darbo informacija';

  @override
  String get organization => 'Organizacija';

  @override
  String get additionalInformation => 'Papildoma informacija';

  @override
  String get addToFavorites => 'Pridėti prie mėgstamų';

  @override
  String get removeFromFavorites => 'Pašalinti iš mėgstamų';

  @override
  String get addedToFavorites => 'Pridėta prie mėgstamų';

  @override
  String get removedFromFavorites => 'Pašalinta iš mėgstamų';

  @override
  String get copiedToClipboard => 'Nukopijuota į iškarpinę';

  @override
  String get contactCopiedToClipboard => 'Kontaktas nukopijuotas į iškarpinę';

  @override
  String get firstName => 'Vardas';

  @override
  String get lastName => 'Pavardė';

  @override
  String get phone => 'Telefonas';

  @override
  String get email => 'El. paštas';

  @override
  String get address => 'Adresas';

  @override
  String get website => 'Svetainė';

  @override
  String get company => 'Įmonė';

  @override
  String get jobTitle => 'Pareigos';

  @override
  String get category => 'Kategorija';

  @override
  String get categories => 'Kategorijos';

  @override
  String get notes => 'Pastabos';

  @override
  String get saveContact => 'Išsaugoti kontaktą';

  @override
  String get saveChanges => 'Išsaugoti pakeitimus';

  @override
  String get savingContact => 'Išsaugomas kontaktas...';

  @override
  String get savingChanges => 'Išsaugomi pakeitimai...';

  @override
  String get firstNameRequired => 'Vardas yra privalomas';

  @override
  String get invalidEmail => 'Įveskite galiojantį el. pašto adresą';

  @override
  String get invalidWebsite => 'Įveskite galiojančią svetainę';

  @override
  String get contactUpdated => 'Kontaktas atnaujintas';

  @override
  String get contactSaved => 'Kontaktas išsaugotas';

  @override
  String get failedToSaveContact => 'Nepavyko išsaugoti kontakto';

  @override
  String get deleteContact => 'Ištrinti kontaktą';

  @override
  String confirmDeleteContact(Object name) {
    return 'Ar tikrai norite ištrinti $name?';
  }

  @override
  String get searchTags => 'Ieškoti žymų...';

  @override
  String get createTag => 'Sukurti žymą';

  @override
  String get editTag => 'Redaguoti žymą';

  @override
  String get tagName => 'Žymos pavadinimas';

  @override
  String get enterTagName => 'Įveskite žymos pavadinimą';

  @override
  String get tagNameRequired => 'Žymos pavadinimas yra privalomas';

  @override
  String get tagNameTooLong =>
      'Žymos pavadinimas gali būti ne ilgesnis nei 50 simbolių';

  @override
  String get color => 'Spalva';

  @override
  String get tagPreview => 'Žymos peržiūra';

  @override
  String get update => 'Atnaujinti';

  @override
  String tagCreated(Object name) {
    return 'Žyma \"$name\" sukurta';
  }

  @override
  String tagUpdated(Object name) {
    return 'Žyma \"$name\" atnaujinta';
  }

  @override
  String tagDeleted(Object name) {
    return 'Žyma \"$name\" ištrinta';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Nepavyko sukurti žymos: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Nepavyko atnaujinti žymos: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Nepavyko ištrinti žymos: $error';
  }

  @override
  String get deleteTag => 'Ištrinti žymą';

  @override
  String confirmDeleteTag(Object name) {
    return 'Ar tikrai norite ištrinti \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktų',
      few: '$count kontaktai',
      one: '1 kontaktas',
    );
    return 'Šią žymą naudoja $_temp0. Ji bus pašalinta iš visų kontaktų.';
  }

  @override
  String get noTagsYet => 'Žymų dar nėra';

  @override
  String get noTagsFound => 'Žymų nerasta';

  @override
  String get createFirstTag => 'Sukurkite pirmą žymą kontaktams tvarkyti';

  @override
  String get tryDifferentSearch => 'Pabandykite kitą paieškos frazę';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktų',
      few: '$count kontaktai',
      one: '1 kontaktas',
      zero: '0 kontaktų',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Ieškoti arba kurti žymas';

  @override
  String get selectedTags => 'Pasirinktos žymos';

  @override
  String get availableTags => 'Galimos žymos';

  @override
  String createTagNamed(Object name) {
    return 'Sukurti \"$name\"';
  }

  @override
  String get categoryPersonal => 'Asmeninė';

  @override
  String get categoryWork => 'Darbas';

  @override
  String get categoryFamily => 'Šeima';

  @override
  String get categoryFriends => 'Draugai';

  @override
  String get categoryBusiness => 'Verslas';

  @override
  String get xlsxExportStylePremium => 'XLSX eksportavimo stilius (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standartinis šviesus';

  @override
  String get xlsxStyleDarkMode => 'Tamsus režimas';

  @override
  String get xlsxStyleCorporateBlue => 'Korporatyvinė mėlyna';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdinė žalia';

  @override
  String get xlsxStyleMidnightPurple => 'Vidurnakčio violetinė';

  @override
  String get xlsxStyleOceanTeal => 'Vandenyno žalsvai mėlyna';

  @override
  String get xlsxStyleRoseGold => 'Rožinis auksas';

  @override
  String get exportContactsDialog =>
      'NetBase išsaugos Excel failą (.xlsx) čia:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nFaile yra Contacts ir Tags lapai.';

  @override
  String get importContactsDialog =>
      'Importuokite naujausią Excel failą (.xlsx) iš vietinio NetBase aplanko.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nTaip pat galite rankiniu būdu pasirinkti konkretų XLSX failą.';

  @override
  String get exportingContacts => 'Eksportuojami kontaktai...';

  @override
  String get importingContacts => 'Importuojami kontaktai...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontaktai eksportuoti į $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Eksportuoti nepavyko: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Importuoti nepavyko: $error';
  }

  @override
  String get importResults => 'Importavimo rezultatai';

  @override
  String totalContactsProcessed(int count) {
    return 'Apdorota kontaktų: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Sėkmingai importuota: $count';
  }

  @override
  String errors(int count) {
    return 'Klaidos: $count';
  }

  @override
  String get errorDetails => 'Klaidos informacija:';

  @override
  String andMoreErrors(int count) {
    return '... ir dar $count klaidos';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importavimas baigtas: importuota $success/$total kontaktų';
  }
}
