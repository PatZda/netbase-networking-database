// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Početna';

  @override
  String get addContact => 'Dodaj kontakt';

  @override
  String get editContact => 'Uredi kontakt';

  @override
  String get tags => 'Oznake';

  @override
  String get settings => 'Postavke';

  @override
  String get appearance => 'Izgled';

  @override
  String get language => 'Jezik';

  @override
  String get systemDefault => 'Zadano sustavom';

  @override
  String get followsDeviceLanguage => 'Koristi jezik uređaja';

  @override
  String get darkMode => 'Tamni način';

  @override
  String get enabled => 'Uključeno';

  @override
  String get disabled => 'Isključeno';

  @override
  String get xlsxExportStyle => 'Stil izvoza XLSX-a';

  @override
  String get premiumAppearance => 'Premium izgled';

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
      'Stvori sigurnosnu kopiju i uključi automatsko sigurnosno kopiranje';

  @override
  String get googleDriveError => 'Pogreška Google Drivea';

  @override
  String get googleDriveConnected => 'Google Drive povezan';

  @override
  String get connectedAccount => 'Povezani račun';

  @override
  String get autoBackup => 'Automatska sigurnosna kopija';

  @override
  String get backupNow => 'Izradi sigurnosnu kopiju sada';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Spremi trenutačni XLSX na Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Vrati iz Google Drivea';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Uvezi najnoviji XLSX iz Google Drivea';

  @override
  String get disconnectGoogleDrive => 'Odspoji Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Isključuje automatsko sigurnosno kopiranje na ovom uređaju';

  @override
  String get lastDriveWarning => 'Zadnje upozorenje Drivea';

  @override
  String get dataManagement => 'Upravljanje podacima';

  @override
  String get exportContacts => 'Izvezi kontakte';

  @override
  String get importContacts => 'Uvezi kontakte';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Spremi XLSX u lokalnu mapu NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Uvezi najnoviji XLSX iz mape NetBase';

  @override
  String get statistics => 'Statistika';

  @override
  String get totalContacts => 'Ukupno kontakata';

  @override
  String get favoriteContacts => 'Omiljeni kontakti';

  @override
  String get totalTags => 'Ukupno oznaka';

  @override
  String get about => 'O aplikaciji';

  @override
  String get appVersion => 'Verzija aplikacije';

  @override
  String get privacyPolicy => 'Pravila privatnosti';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Pomoć i podrška';

  @override
  String get privacyPolicyBody =>
      'Pravila privatnosti NetBasea\n\n1. Prikupljanje podataka\nNetBase podatke o vašim kontaktima sprema lokalno na vašem uređaju. Ne prikupljamo niti šaljemo vaše osobne podatke na vanjske poslužitelje.\n\n2. Pohrana podataka\nSvi podaci o kontaktima pohranjuju se lokalno u SQLite bazu podataka. Neobavezna sigurnosna kopija na Google Drive zahtijeva vaš izričiti pristanak.\n\n3. Dopuštenja\nAplikacija može zatražiti dopuštenja za kontakte, pohranu i kameru kako bi omogućila sve funkcije.\n\n4. Usluge trećih strana\nIntegracija s Google Driveom nije obavezna i podliježe Googleovim pravilima privatnosti.';

  @override
  String get helpAndSupportBody =>
      'Pomoć za NetBase\n\nPočetak rada:\n• Dodirnite gumb + za dodavanje prvog kontakta\n• Koristite oznake za organiziranje kontakata prema interesima ili grupama\n• Povucite kontakt ulijevo da biste ga označili kao omiljenog\n• Povucite kontakt udesno da biste ga izbrisali\n\nFunkcije:\n• Pretraživanje kontakata po imenu, e-pošti ili telefonu\n• Filtriranje po kategorijama i oznakama\n• Podrška za tamnu i svijetlu temu\n• Lokalna pohrana podataka radi privatnosti\n\nTrebate dodatnu pomoć?\nPišite nam na pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Odustani';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Izbriši';

  @override
  String get close => 'Zatvori';

  @override
  String get edit => 'Uredi';

  @override
  String get share => 'Podijeli';

  @override
  String get save => 'Spremi';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String get undo => 'Poništi';

  @override
  String get favorite => 'Omiljeno';

  @override
  String get unfavorite => 'Ukloni iz omiljenih';

  @override
  String get chooseFile => 'Odaberi datoteku';

  @override
  String get importLatest => 'Uvezi najnovije';

  @override
  String get export => 'Izvezi';

  @override
  String get import => 'Uvezi';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakata',
      few: '$count kontakta',
      one: '1 kontakt',
      zero: '0 kontakata',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Pretraži kontakte...';

  @override
  String get clearSearch => 'Očisti pretraživanje';

  @override
  String get showAllContacts => 'Prikaži sve kontakte';

  @override
  String get showFavoritesOnly => 'Prikaži samo omiljene';

  @override
  String get errorLoadingContacts => 'Pogreška pri učitavanju kontakata';

  @override
  String get noContactsFound => 'Nema pronađenih kontakata';

  @override
  String get noContactsYet => 'Još nema kontakata';

  @override
  String get tryAdjustingFilters => 'Pokušajte prilagoditi filtre';

  @override
  String get addFirstContactToStart => 'Dodajte prvi kontakt za početak';

  @override
  String contactDeleted(Object name) {
    return '$name izbrisan';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name ažuriran',
        'false': '$name uspješno dodan',
        'other': '$name spremljen',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kontakt nije moguće ažurirati: $error',
        'false': 'Kontakt nije moguće dodati: $error',
        'other': 'Kontakt nije moguće spremiti: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Osnovni podaci';

  @override
  String get contactInformation => 'Podaci za kontakt';

  @override
  String get socialMedia => 'Društvene mreže';

  @override
  String get noSocialLinksAdded => 'Nisu dodane poveznice na društvene mreže';

  @override
  String get addSocialLink => 'Dodaj poveznicu na društvenu mrežu';

  @override
  String get editSocialLink => 'Uredi poveznicu na društvenu mrežu';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Prilagođeni naziv platforme';

  @override
  String get profileUrl => 'URL profila';

  @override
  String get urlCannotBeEmpty => 'URL ne smije biti prazan';

  @override
  String get other => 'Ostalo';

  @override
  String get workInformation => 'Poslovni podaci';

  @override
  String get organization => 'Organizacija';

  @override
  String get additionalInformation => 'Dodatne informacije';

  @override
  String get addToFavorites => 'Dodaj u omiljene';

  @override
  String get removeFromFavorites => 'Ukloni iz omiljenih';

  @override
  String get addedToFavorites => 'Dodano u omiljene';

  @override
  String get removedFromFavorites => 'Uklonjeno iz omiljenih';

  @override
  String get copiedToClipboard => 'Kopirano u međuspremnik';

  @override
  String get contactCopiedToClipboard => 'Kontakt kopiran u međuspremnik';

  @override
  String get firstName => 'Ime';

  @override
  String get lastName => 'Prezime';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-pošta';

  @override
  String get address => 'Adresa';

  @override
  String get website => 'Web-stranica';

  @override
  String get company => 'Tvrtka';

  @override
  String get jobTitle => 'Radno mjesto';

  @override
  String get category => 'Kategorija';

  @override
  String get categories => 'Kategorije';

  @override
  String get notes => 'Bilješke';

  @override
  String get saveContact => 'Spremi kontakt';

  @override
  String get saveChanges => 'Spremi promjene';

  @override
  String get savingContact => 'Spremanje kontakta...';

  @override
  String get savingChanges => 'Spremanje promjena...';

  @override
  String get firstNameRequired => 'Ime je obavezno';

  @override
  String get invalidEmail => 'Unesite valjanu adresu e-pošte';

  @override
  String get invalidWebsite => 'Unesite valjanu web-stranicu';

  @override
  String get contactUpdated => 'Kontakt ažuriran';

  @override
  String get contactSaved => 'Kontakt spremljen';

  @override
  String get failedToSaveContact => 'Kontakt nije moguće spremiti';

  @override
  String get deleteContact => 'Izbriši kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Jeste li sigurni da želite izbrisati $name?';
  }

  @override
  String get searchTags => 'Pretraži oznake...';

  @override
  String get createTag => 'Stvori oznaku';

  @override
  String get editTag => 'Uredi oznaku';

  @override
  String get tagName => 'Naziv oznake';

  @override
  String get enterTagName => 'Unesite naziv oznake';

  @override
  String get tagNameRequired => 'Naziv oznake je obavezan';

  @override
  String get tagNameTooLong => 'Naziv oznake može imati najviše 50 znakova';

  @override
  String get color => 'Boja';

  @override
  String get tagPreview => 'Pregled oznake';

  @override
  String get update => 'Ažuriraj';

  @override
  String tagCreated(Object name) {
    return 'Oznaka \"$name\" stvorena';
  }

  @override
  String tagUpdated(Object name) {
    return 'Oznaka \"$name\" ažurirana';
  }

  @override
  String tagDeleted(Object name) {
    return 'Oznaka \"$name\" izbrisana';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Oznaku nije moguće stvoriti: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Oznaku nije moguće ažurirati: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Oznaku nije moguće izbrisati: $error';
  }

  @override
  String get deleteTag => 'Izbriši oznaku';

  @override
  String confirmDeleteTag(Object name) {
    return 'Jeste li sigurni da želite izbrisati \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakata',
      few: '$count kontakta',
      one: '1 kontakt',
    );
    return 'Ovu oznaku koristi $_temp0. Bit će uklonjena iz svih kontakata.';
  }

  @override
  String get noTagsYet => 'Još nema oznaka';

  @override
  String get noTagsFound => 'Nema pronađenih oznaka';

  @override
  String get createFirstTag =>
      'Stvorite prvu oznaku za organiziranje kontakata';

  @override
  String get tryDifferentSearch => 'Pokušajte s drugim pojmom za pretraživanje';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakata',
      few: '$count kontakta',
      one: '1 kontakt',
      zero: '0 kontakata',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Pretraži ili stvori oznake';

  @override
  String get selectedTags => 'Odabrane oznake';

  @override
  String get availableTags => 'Dostupne oznake';

  @override
  String createTagNamed(Object name) {
    return 'Stvori \"$name\"';
  }

  @override
  String get categoryPersonal => 'Osobno';

  @override
  String get categoryWork => 'Posao';

  @override
  String get categoryFamily => 'Obitelj';

  @override
  String get categoryFriends => 'Prijatelji';

  @override
  String get categoryBusiness => 'Poslovno';

  @override
  String get xlsxExportStylePremium => 'Stil izvoza XLSX-a (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standardno svijetlo';

  @override
  String get xlsxStyleDarkMode => 'Tamni način';

  @override
  String get xlsxStyleCorporateBlue => 'Korporativno plava';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdno zelena';

  @override
  String get xlsxStyleMidnightPurple => 'Ponoćno ljubičasta';

  @override
  String get xlsxStyleOceanTeal => 'Oceanski tirkizna';

  @override
  String get xlsxStyleRoseGold => 'Ružičasto zlato';

  @override
  String get exportContactsDialog =>
      'NetBase će spremiti Excel datoteku (.xlsx) u:\n\nAndroid: Downloads/NetBase\niPhone: Datoteke > Na mom iPhoneu > NetBase > NetBase\n\nDatoteka sadrži listove Contacts i Tags.';

  @override
  String get importContactsDialog =>
      'Uvezite najnoviju Excel datoteku (.xlsx) iz lokalne mape NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Datoteke > Na mom iPhoneu > NetBase > NetBase\n\nMožete i ručno odabrati određenu XLSX datoteku.';

  @override
  String get exportingContacts => 'Izvoz kontakata...';

  @override
  String get importingContacts => 'Uvoz kontakata...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakti izvezeni u $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Izvoz nije uspio: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Uvoz nije uspio: $error';
  }

  @override
  String get importResults => 'Rezultati uvoza';

  @override
  String totalContactsProcessed(int count) {
    return 'Obrađeni kontakti: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Uspješno uvezeno: $count';
  }

  @override
  String errors(int count) {
    return 'Pogreške: $count';
  }

  @override
  String get errorDetails => 'Detalji pogreške:';

  @override
  String andMoreErrors(int count) {
    return '... i još $count pogrešaka';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Uvoz dovršen: $success/$total kontakata uvezeno';
  }
}
