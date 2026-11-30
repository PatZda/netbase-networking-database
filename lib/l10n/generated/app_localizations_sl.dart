// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Domov';

  @override
  String get addContact => 'Dodaj stik';

  @override
  String get editContact => 'Uredi stik';

  @override
  String get tags => 'Oznake';

  @override
  String get settings => 'Nastavitve';

  @override
  String get appearance => 'Videz';

  @override
  String get language => 'Jezik';

  @override
  String get systemDefault => 'Sistemsko privzeto';

  @override
  String get followsDeviceLanguage => 'Uporablja jezik naprave';

  @override
  String get darkMode => 'Temni način';

  @override
  String get enabled => 'Vklopljeno';

  @override
  String get disabled => 'Izklopljeno';

  @override
  String get xlsxExportStyle => 'Slog izvoza XLSX';

  @override
  String get premiumAppearance => 'Premium videz';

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
  String get connectGoogleDrive => 'Poveži Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Ustvari varnostno kopijo in vklopi samodejno kopiranje';

  @override
  String get googleDriveError => 'Napaka Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive je povezan';

  @override
  String get connectedAccount => 'Povezan račun';

  @override
  String get autoBackup => 'Samodejna varnostna kopija';

  @override
  String get backupNow => 'Varnostno kopiraj zdaj';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Shrani trenutni XLSX v Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Obnovi iz Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Uvozi najnovejši XLSX iz Google Drive';

  @override
  String get disconnectGoogleDrive => 'Prekini povezavo z Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Izklopi samodejno varnostno kopiranje na tej napravi';

  @override
  String get lastDriveWarning => 'Zadnje opozorilo Drive';

  @override
  String get dataManagement => 'Upravljanje podatkov';

  @override
  String get exportContacts => 'Izvozi stike';

  @override
  String get importContacts => 'Uvozi stike';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Shrani XLSX v lokalno mapo NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Uvozi najnovejši XLSX iz mape NetBase';

  @override
  String get statistics => 'Statistika';

  @override
  String get totalContacts => 'Skupaj stikov';

  @override
  String get favoriteContacts => 'Priljubljeni stiki';

  @override
  String get totalTags => 'Skupaj oznak';

  @override
  String get about => 'O aplikaciji';

  @override
  String get appVersion => 'Različica aplikacije';

  @override
  String get privacyPolicy => 'Pravilnik o zasebnosti';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Pomoč in podpora';

  @override
  String get privacyPolicyBody =>
      'Pravilnik o zasebnosti NetBase\n\n1. Zbiranje podatkov\nNetBase podatke o vaših stikih shranjuje lokalno v vaši napravi. Vaših osebnih podatkov ne zbiramo in jih ne pošiljamo na zunanje strežnike.\n\n2. Shranjevanje podatkov\nVsi podatki o stikih so shranjeni lokalno v podatkovni zbirki SQLite. Neobvezna varnostna kopija v Google Drive zahteva vaše izrecno soglasje.\n\n3. Dovoljenja\nAplikacija lahko zahteva dovoljenja za stike, shrambo in kamero, da lahko zagotovi vse funkcije.\n\n4. Storitve tretjih oseb\nIntegracija z Google Drive je neobvezna in sledi Googlovemu pravilniku o zasebnosti.';

  @override
  String get helpAndSupportBody =>
      'Pomoč NetBase\n\nZačetek:\n• Tapnite gumb +, da dodate prvi stik\n• Uporabite oznake za organiziranje stikov po interesih ali skupinah\n• Povlecite stik v levo, da ga označite kot priljubljenega\n• Povlecite stik v desno, da ga izbrišete\n\nFunkcije:\n• Iskanje stikov po imenu, e-pošti ali telefonu\n• Filtriranje po kategorijah in oznakah\n• Podpora za temno in svetlo temo\n• Lokalno shranjevanje podatkov za več zasebnosti\n\nPotrebujete dodatno pomoč?\nPišite nam na pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Prekliči';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Izbriši';

  @override
  String get close => 'Zapri';

  @override
  String get edit => 'Uredi';

  @override
  String get share => 'Deli';

  @override
  String get save => 'Shrani';

  @override
  String get retry => 'Poskusi znova';

  @override
  String get undo => 'Razveljavi';

  @override
  String get favorite => 'Priljubljeno';

  @override
  String get unfavorite => 'Odstrani iz priljubljenih';

  @override
  String get chooseFile => 'Izberi datoteko';

  @override
  String get importLatest => 'Uvozi najnovejše';

  @override
  String get export => 'Izvozi';

  @override
  String get import => 'Uvozi';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stikov',
      few: '$count stiki',
      two: '2 stika',
      one: '1 stik',
      zero: '0 stikov',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Išči stike...';

  @override
  String get clearSearch => 'Počisti iskanje';

  @override
  String get showAllContacts => 'Prikaži vse stike';

  @override
  String get showFavoritesOnly => 'Prikaži samo priljubljene';

  @override
  String get errorLoadingContacts => 'Napaka pri nalaganju stikov';

  @override
  String get noContactsFound => 'Ni najdenih stikov';

  @override
  String get noContactsYet => 'Stikov še ni';

  @override
  String get tryAdjustingFilters => 'Poskusite prilagoditi filtre';

  @override
  String get addFirstContactToStart => 'Dodajte prvi stik za začetek';

  @override
  String contactDeleted(Object name) {
    return '$name izbrisan';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name posodobljen',
        'false': '$name uspešno dodan',
        'other': '$name shranjen',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Stika ni bilo mogoče posodobiti: $error',
        'false': 'Stika ni bilo mogoče dodati: $error',
        'other': 'Stika ni bilo mogoče shraniti: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Osnovni podatki';

  @override
  String get contactInformation => 'Kontaktni podatki';

  @override
  String get socialMedia => 'Družbena omrežja';

  @override
  String get noSocialLinksAdded => 'Ni dodanih povezav do družbenih omrežij';

  @override
  String get addSocialLink => 'Dodaj povezavo do družbenega omrežja';

  @override
  String get editSocialLink => 'Uredi povezavo do družbenega omrežja';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Ime platforme po meri';

  @override
  String get profileUrl => 'URL profila';

  @override
  String get urlCannotBeEmpty => 'URL ne sme biti prazen';

  @override
  String get other => 'Drugo';

  @override
  String get workInformation => 'Službeni podatki';

  @override
  String get organization => 'Organizacija';

  @override
  String get additionalInformation => 'Dodatne informacije';

  @override
  String get addToFavorites => 'Dodaj med priljubljene';

  @override
  String get removeFromFavorites => 'Odstrani iz priljubljenih';

  @override
  String get addedToFavorites => 'Dodano med priljubljene';

  @override
  String get removedFromFavorites => 'Odstranjeno iz priljubljenih';

  @override
  String get copiedToClipboard => 'Kopirano v odložišče';

  @override
  String get contactCopiedToClipboard => 'Stik kopiran v odložišče';

  @override
  String get firstName => 'Ime';

  @override
  String get lastName => 'Priimek';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-pošta';

  @override
  String get address => 'Naslov';

  @override
  String get website => 'Spletna stran';

  @override
  String get company => 'Podjetje';

  @override
  String get jobTitle => 'Naziv delovnega mesta';

  @override
  String get category => 'Kategorija';

  @override
  String get categories => 'Kategorije';

  @override
  String get notes => 'Opombe';

  @override
  String get saveContact => 'Shrani stik';

  @override
  String get saveChanges => 'Shrani spremembe';

  @override
  String get savingContact => 'Shranjevanje stika...';

  @override
  String get savingChanges => 'Shranjevanje sprememb...';

  @override
  String get firstNameRequired => 'Ime je obvezno';

  @override
  String get invalidEmail => 'Vnesite veljaven e-poštni naslov';

  @override
  String get invalidWebsite => 'Vnesite veljavno spletno stran';

  @override
  String get contactUpdated => 'Stik posodobljen';

  @override
  String get contactSaved => 'Stik shranjen';

  @override
  String get failedToSaveContact => 'Stika ni bilo mogoče shraniti';

  @override
  String get deleteContact => 'Izbriši stik';

  @override
  String confirmDeleteContact(Object name) {
    return 'Ali res želite izbrisati $name?';
  }

  @override
  String get searchTags => 'Išči oznake...';

  @override
  String get createTag => 'Ustvari oznako';

  @override
  String get editTag => 'Uredi oznako';

  @override
  String get tagName => 'Ime oznake';

  @override
  String get enterTagName => 'Vnesite ime oznake';

  @override
  String get tagNameRequired => 'Ime oznake je obvezno';

  @override
  String get tagNameTooLong => 'Ime oznake lahko vsebuje največ 50 znakov';

  @override
  String get color => 'Barva';

  @override
  String get tagPreview => 'Predogled oznake';

  @override
  String get update => 'Posodobi';

  @override
  String tagCreated(Object name) {
    return 'Oznaka \"$name\" ustvarjena';
  }

  @override
  String tagUpdated(Object name) {
    return 'Oznaka \"$name\" posodobljena';
  }

  @override
  String tagDeleted(Object name) {
    return 'Oznaka \"$name\" izbrisana';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Oznake ni bilo mogoče ustvariti: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Oznake ni bilo mogoče posodobiti: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Oznake ni bilo mogoče izbrisati: $error';
  }

  @override
  String get deleteTag => 'Izbriši oznako';

  @override
  String confirmDeleteTag(Object name) {
    return 'Ali res želite izbrisati \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stikov',
      few: '$count stiki',
      two: '2 stika',
      one: '1 stik',
    );
    return 'To oznako uporablja $_temp0. Odstranjena bo iz vseh stikov.';
  }

  @override
  String get noTagsYet => 'Oznak še ni';

  @override
  String get noTagsFound => 'Ni najdenih oznak';

  @override
  String get createFirstTag => 'Ustvarite prvo oznako za organiziranje stikov';

  @override
  String get tryDifferentSearch => 'Poskusite z drugim iskalnim izrazom';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stikov',
      few: '$count stiki',
      two: '2 stika',
      one: '1 stik',
      zero: '0 stikov',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Išči ali ustvari oznake';

  @override
  String get selectedTags => 'Izbrane oznake';

  @override
  String get availableTags => 'Razpoložljive oznake';

  @override
  String createTagNamed(Object name) {
    return 'Ustvari \"$name\"';
  }

  @override
  String get categoryPersonal => 'Osebno';

  @override
  String get categoryWork => 'Delo';

  @override
  String get categoryFamily => 'Družina';

  @override
  String get categoryFriends => 'Prijatelji';

  @override
  String get categoryBusiness => 'Poslovno';

  @override
  String get xlsxExportStylePremium => 'Slog izvoza XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standardno svetlo';

  @override
  String get xlsxStyleDarkMode => 'Temni način';

  @override
  String get xlsxStyleCorporateBlue => 'Poslovno modra';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdno zelena';

  @override
  String get xlsxStyleMidnightPurple => 'Polnočno vijolična';

  @override
  String get xlsxStyleOceanTeal => 'Oceansko turkizna';

  @override
  String get xlsxStyleRoseGold => 'Rožnato zlato';

  @override
  String get exportContactsDialog =>
      'NetBase bo shranil Excelovo datoteko (.xlsx) v:\n\nAndroid: Downloads/NetBase\niPhone: Datoteke > Na mojem iPhonu > NetBase > NetBase\n\nDatoteka vsebuje lista Contacts in Tags.';

  @override
  String get importContactsDialog =>
      'Uvozite najnovejšo Excelovo datoteko (.xlsx) iz lokalne mape NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Datoteke > Na mojem iPhonu > NetBase > NetBase\n\nLahko tudi ročno izberete določeno datoteko XLSX.';

  @override
  String get exportingContacts => 'Izvažanje stikov...';

  @override
  String get importingContacts => 'Uvažanje stikov...';

  @override
  String contactsExportedTo(Object path) {
    return 'Stiki izvoženi v $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Izvoz ni uspel: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Uvoz ni uspel: $error';
  }

  @override
  String get importResults => 'Rezultati uvoza';

  @override
  String totalContactsProcessed(int count) {
    return 'Obdelani stiki: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Uspešno uvoženo: $count';
  }

  @override
  String errors(int count) {
    return 'Napake: $count';
  }

  @override
  String get errorDetails => 'Podrobnosti napake:';

  @override
  String andMoreErrors(int count) {
    return '... in še $count napak';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Uvoz končan: $success/$total stikov uvoženih';
  }
}
