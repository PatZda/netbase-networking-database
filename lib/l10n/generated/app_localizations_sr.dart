// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Početna';

  @override
  String get addContact => 'Dodaj kontakt';

  @override
  String get editContact => 'Izmeni kontakt';

  @override
  String get tags => 'Oznake';

  @override
  String get settings => 'Podešavanja';

  @override
  String get appearance => 'Izgled';

  @override
  String get language => 'Jezik';

  @override
  String get systemDefault => 'Podrazumevano po sistemu';

  @override
  String get followsDeviceLanguage => 'Koristi jezik uređaja';

  @override
  String get darkMode => 'Tamni režim';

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
      'Napravi rezervnu kopiju i uključi automatski backup';

  @override
  String get googleDriveError => 'Greška Google Drive-a';

  @override
  String get googleDriveConnected => 'Google Drive je povezan';

  @override
  String get connectedAccount => 'Povezani nalog';

  @override
  String get autoBackup => 'Automatski backup';

  @override
  String get backupNow => 'Napravi backup sada';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Sačuvaj trenutni XLSX na Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Vrati iz Google Drive-a';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Uvezi najnoviji XLSX iz Google Drive-a';

  @override
  String get disconnectGoogleDrive => 'Prekini vezu sa Google Drive-om';

  @override
  String get turnsOffAutoBackup =>
      'Isključuje automatski backup na ovom uređaju';

  @override
  String get lastDriveWarning => 'Poslednje upozorenje Drive-a';

  @override
  String get dataManagement => 'Upravljanje podacima';

  @override
  String get exportContacts => 'Izvezi kontakte';

  @override
  String get importContacts => 'Uvezi kontakte';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Sačuvaj XLSX u lokalni NetBase folder';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Uvezi najnoviji XLSX iz NetBase foldera';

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
  String get privacyPolicy => 'Politika privatnosti';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Pomoć i podrška';

  @override
  String get privacyPolicyBody =>
      'NetBase politika privatnosti\n\n1. Prikupljanje podataka\nNetBase čuva podatke o vašim kontaktima lokalno na vašem uređaju. Ne prikupljamo niti šaljemo vaše lične podatke na spoljne servere.\n\n2. Čuvanje podataka\nSvi podaci o kontaktima čuvaju se lokalno u SQLite bazi podataka. Opcioni backup na Google Drive zahteva vaš izričit pristanak.\n\n3. Dozvole\nAplikacija može zatražiti dozvole za kontakte, skladište i kameru kako bi omogućila sve funkcije.\n\n4. Usluge trećih strana\nIntegracija sa Google Drive-om je opciona i podleže Google-ovoj politici privatnosti.';

  @override
  String get helpAndSupportBody =>
      'NetBase pomoć\n\nPočetak rada:\n• Dodirnite dugme + da dodate prvi kontakt\n• Koristite oznake da organizujete kontakte po interesovanjima ili grupama\n• Prevucite kontakt ulevo da ga označite kao omiljen\n• Prevucite kontakt udesno da ga izbrišete\n\nFunkcije:\n• Pretražujte kontakte po imenu, e-pošti ili telefonu\n• Filtrirajte po kategorijama i oznakama\n• Podrška za tamnu i svetlu temu\n• Lokalno čuvanje podataka radi privatnosti\n\nTreba vam još pomoći?\nPišite nam na pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Otkaži';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Izbriši';

  @override
  String get close => 'Zatvori';

  @override
  String get edit => 'Izmeni';

  @override
  String get share => 'Podeli';

  @override
  String get save => 'Sačuvaj';

  @override
  String get retry => 'Pokušaj ponovo';

  @override
  String get undo => 'Opozovi';

  @override
  String get favorite => 'Omiljeno';

  @override
  String get unfavorite => 'Ukloni iz omiljenih';

  @override
  String get chooseFile => 'Izaberi fajl';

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
  String get clearSearch => 'Obriši pretragu';

  @override
  String get showAllContacts => 'Prikaži sve kontakte';

  @override
  String get showFavoritesOnly => 'Prikaži samo omiljene';

  @override
  String get errorLoadingContacts => 'Greška pri učitavanju kontakata';

  @override
  String get noContactsFound => 'Nema pronađenih kontakata';

  @override
  String get noContactsYet => 'Još nema kontakata';

  @override
  String get tryAdjustingFilters => 'Pokušajte da prilagodite filtere';

  @override
  String get addFirstContactToStart => 'Dodajte prvi kontakt za početak';

  @override
  String contactDeleted(Object name) {
    return '$name je izbrisan';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name je ažuriran',
        'false': '$name je uspešno dodat',
        'other': '$name je sačuvan',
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
        'other': 'Kontakt nije moguće sačuvati: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Osnovni podaci';

  @override
  String get contactInformation => 'Kontakt podaci';

  @override
  String get socialMedia => 'Društvene mreže';

  @override
  String get noSocialLinksAdded => 'Nema dodatih linkova ka društvenim mrežama';

  @override
  String get addSocialLink => 'Dodaj link ka društvenoj mreži';

  @override
  String get editSocialLink => 'Izmeni link ka društvenoj mreži';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Prilagođeni naziv platforme';

  @override
  String get profileUrl => 'URL profila';

  @override
  String get urlCannotBeEmpty => 'URL ne sme biti prazan';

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
  String get addedToFavorites => 'Dodato u omiljene';

  @override
  String get removedFromFavorites => 'Uklonjeno iz omiljenih';

  @override
  String get copiedToClipboard => 'Kopirano u privremenu memoriju';

  @override
  String get contactCopiedToClipboard =>
      'Kontakt je kopiran u privremenu memoriju';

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
  String get website => 'Veb-sajt';

  @override
  String get company => 'Kompanija';

  @override
  String get jobTitle => 'Radno mesto';

  @override
  String get category => 'Kategorija';

  @override
  String get categories => 'Kategorije';

  @override
  String get notes => 'Beleške';

  @override
  String get saveContact => 'Sačuvaj kontakt';

  @override
  String get saveChanges => 'Sačuvaj izmene';

  @override
  String get savingContact => 'Čuvanje kontakta...';

  @override
  String get savingChanges => 'Čuvanje izmena...';

  @override
  String get firstNameRequired => 'Ime je obavezno';

  @override
  String get invalidEmail => 'Unesite važeću adresu e-pošte';

  @override
  String get invalidWebsite => 'Unesite važeći veb-sajt';

  @override
  String get contactUpdated => 'Kontakt je ažuriran';

  @override
  String get contactSaved => 'Kontakt je sačuvan';

  @override
  String get failedToSaveContact => 'Kontakt nije moguće sačuvati';

  @override
  String get deleteContact => 'Izbriši kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Da li ste sigurni da želite da izbrišete $name?';
  }

  @override
  String get searchTags => 'Pretraži oznake...';

  @override
  String get createTag => 'Napravi oznaku';

  @override
  String get editTag => 'Izmeni oznaku';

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
    return 'Oznaka \"$name\" je napravljena';
  }

  @override
  String tagUpdated(Object name) {
    return 'Oznaka \"$name\" je ažurirana';
  }

  @override
  String tagDeleted(Object name) {
    return 'Oznaka \"$name\" je izbrisana';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Oznaku nije moguće napraviti: $error';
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
    return 'Da li ste sigurni da želite da izbrišete \"$name\"?';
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
    return 'Ovu oznaku koristi $_temp0. Biće uklonjena iz svih kontakata.';
  }

  @override
  String get noTagsYet => 'Još nema oznaka';

  @override
  String get noTagsFound => 'Nema pronađenih oznaka';

  @override
  String get createFirstTag => 'Napravite prvu oznaku da organizujete kontakte';

  @override
  String get tryDifferentSearch => 'Pokušajte drugi termin za pretragu';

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
  String get searchOrCreateTags => 'Pretraži ili napravi oznake';

  @override
  String get selectedTags => 'Izabrane oznake';

  @override
  String get availableTags => 'Dostupne oznake';

  @override
  String createTagNamed(Object name) {
    return 'Napravi \"$name\"';
  }

  @override
  String get categoryPersonal => 'Lično';

  @override
  String get categoryWork => 'Posao';

  @override
  String get categoryFamily => 'Porodica';

  @override
  String get categoryFriends => 'Prijatelji';

  @override
  String get categoryBusiness => 'Poslovno';

  @override
  String get xlsxExportStylePremium => 'Stil izvoza XLSX-a (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standardni svetli';

  @override
  String get xlsxStyleDarkMode => 'Tamni režim';

  @override
  String get xlsxStyleCorporateBlue => 'Korporativno plava';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdno zelena';

  @override
  String get xlsxStyleMidnightPurple => 'Ponoćno ljubičasta';

  @override
  String get xlsxStyleOceanTeal => 'Okeanski tirkizna';

  @override
  String get xlsxStyleRoseGold => 'Ružičasto zlato';

  @override
  String get exportContactsDialog =>
      'NetBase će sačuvati Excel (.xlsx) fajl na:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nFajl sadrži listove Contacts i Tags.';

  @override
  String get importContactsDialog =>
      'Uvezite najnoviji Excel (.xlsx) fajl iz lokalnog NetBase foldera.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nMožete i ručno izabrati određeni XLSX fajl.';

  @override
  String get exportingContacts => 'Izvoz kontakata...';

  @override
  String get importingContacts => 'Uvoz kontakata...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakti su izvezeni u $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Izvoz nije uspeo: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Uvoz nije uspeo: $error';
  }

  @override
  String get importResults => 'Rezultati uvoza';

  @override
  String totalContactsProcessed(int count) {
    return 'Obrađeno kontakata: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Uspešno uvezeno: $count';
  }

  @override
  String errors(int count) {
    return 'Greške: $count';
  }

  @override
  String get errorDetails => 'Detalji greške:';

  @override
  String andMoreErrors(int count) {
    return '... i još $count grešaka';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Uvoz završen: $success/$total kontakata uvezeno';
  }
}
