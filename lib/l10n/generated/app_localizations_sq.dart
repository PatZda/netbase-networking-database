// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Kryefaqja';

  @override
  String get addContact => 'Shto kontakt';

  @override
  String get editContact => 'Ndrysho kontaktin';

  @override
  String get tags => 'Etiketa';

  @override
  String get settings => 'Cilësimet';

  @override
  String get appearance => 'Pamja';

  @override
  String get language => 'Gjuha';

  @override
  String get systemDefault => 'Sipas sistemit';

  @override
  String get followsDeviceLanguage => 'Përdor gjuhën e pajisjes';

  @override
  String get darkMode => 'Modaliteti i errët';

  @override
  String get enabled => 'Aktivizuar';

  @override
  String get disabled => 'Çaktivizuar';

  @override
  String get xlsxExportStyle => 'Stili i eksportit XLSX';

  @override
  String get premiumAppearance => 'Pamje premium';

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
  String get connectGoogleDrive => 'Lidh Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Krijo kopje rezervë dhe aktivizo backup automatik';

  @override
  String get googleDriveError => 'Gabim në Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive është lidhur';

  @override
  String get connectedAccount => 'Llogaria e lidhur';

  @override
  String get autoBackup => 'Backup automatik';

  @override
  String get backupNow => 'Bëj backup tani';

  @override
  String get saveCurrentXlsxToGoogleDrive => 'Ruaj XLSX aktual në Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Rikthe nga Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importo XLSX-in më të ri nga Google Drive';

  @override
  String get disconnectGoogleDrive => 'Shkëput Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Çaktivizon backup-in automatik në këtë pajisje';

  @override
  String get lastDriveWarning => 'Paralajmërimi i fundit i Drive';

  @override
  String get dataManagement => 'Menaxhimi i të dhënave';

  @override
  String get exportContacts => 'Eksporto kontaktet';

  @override
  String get importContacts => 'Importo kontaktet';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Ruaj XLSX në dosjen lokale NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importo XLSX-in më të ri nga dosja NetBase';

  @override
  String get statistics => 'Statistika';

  @override
  String get totalContacts => 'Kontaktet gjithsej';

  @override
  String get favoriteContacts => 'Kontaktet e preferuara';

  @override
  String get totalTags => 'Etiketat gjithsej';

  @override
  String get about => 'Rreth aplikacionit';

  @override
  String get appVersion => 'Versioni i aplikacionit';

  @override
  String get privacyPolicy => 'Politika e privatësisë';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Ndihmë dhe mbështetje';

  @override
  String get privacyPolicyBody =>
      'Politika e privatësisë e NetBase\n\n1. Mbledhja e të dhënave\nNetBase i ruan të dhënat e kontakteve tuaja lokalisht në pajisjen tuaj. Ne nuk mbledhim dhe nuk dërgojmë të dhënat tuaja personale në serverë të jashtëm.\n\n2. Ruajtja e të dhënave\nTë gjitha të dhënat e kontakteve ruhen lokalisht duke përdorur bazën e të dhënave SQLite. Backup-i opsional në Google Drive kërkon pëlqimin tuaj të qartë.\n\n3. Lejet\nAplikacioni mund të kërkojë leje për kontaktet, hapësirën e ruajtjes dhe kamerën për të ofruar funksionalitet të plotë.\n\n4. Shërbime të palëve të treta\nIntegrimi me Google Drive është opsional dhe ndjek politikën e privatësisë së Google.';

  @override
  String get helpAndSupportBody =>
      'Ndihma për NetBase\n\nSi të filloni:\n• Prekni butonin + për të shtuar kontaktin e parë\n• Përdorni etiketa për të organizuar kontaktet sipas interesave ose grupeve\n• Rrëshqitni majtas mbi një kontakt për ta shënuar si të preferuar\n• Rrëshqitni djathtas mbi një kontakt për ta fshirë\n\nFunksionet:\n• Kërkoni kontakte sipas emrit, emailit ose telefonit\n• Filtroni sipas kategorive dhe etiketave\n• Mbështetje për temën e errët dhe të çelët\n• Ruajtje lokale e të dhënave për privatësi\n\nKeni nevojë për më shumë ndihmë?\nNa kontaktoni në pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Anulo';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Fshi';

  @override
  String get close => 'Mbyll';

  @override
  String get edit => 'Ndrysho';

  @override
  String get share => 'Ndaj';

  @override
  String get save => 'Ruaj';

  @override
  String get retry => 'Provo përsëri';

  @override
  String get undo => 'Zhbëj';

  @override
  String get favorite => 'I preferuar';

  @override
  String get unfavorite => 'Hiq nga të preferuarat';

  @override
  String get chooseFile => 'Zgjidh skedarin';

  @override
  String get importLatest => 'Importo më të fundit';

  @override
  String get export => 'Eksporto';

  @override
  String get import => 'Importo';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakte',
      one: '1 kontakt',
      zero: '0 kontakte',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Kërko kontakte...';

  @override
  String get clearSearch => 'Pastro kërkimin';

  @override
  String get showAllContacts => 'Shfaq të gjitha kontaktet';

  @override
  String get showFavoritesOnly => 'Shfaq vetëm të preferuarat';

  @override
  String get errorLoadingContacts => 'Gabim gjatë ngarkimit të kontakteve';

  @override
  String get noContactsFound => 'Nuk u gjetën kontakte';

  @override
  String get noContactsYet => 'Ende nuk ka kontakte';

  @override
  String get tryAdjustingFilters => 'Provoni të ndryshoni filtrat';

  @override
  String get addFirstContactToStart => 'Shtoni kontaktin e parë për të filluar';

  @override
  String contactDeleted(Object name) {
    return '$name u fshi';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name u përditësua',
        'false': '$name u shtua me sukses',
        'other': '$name u ruajt',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kontakti nuk mund të përditësohej: $error',
        'false': 'Kontakti nuk mund të shtohej: $error',
        'other': 'Kontakti nuk mund të ruhej: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Informacion bazë';

  @override
  String get contactInformation => 'Informacion kontakti';

  @override
  String get socialMedia => 'Rrjete sociale';

  @override
  String get noSocialLinksAdded => 'Nuk janë shtuar lidhje sociale';

  @override
  String get addSocialLink => 'Shto lidhje sociale';

  @override
  String get editSocialLink => 'Ndrysho lidhjen sociale';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Emër i personalizuar i platformës';

  @override
  String get profileUrl => 'URL e profilit';

  @override
  String get urlCannotBeEmpty => 'URL-ja nuk mund të jetë bosh';

  @override
  String get other => 'Tjetër';

  @override
  String get workInformation => 'Informacion pune';

  @override
  String get organization => 'Organizata';

  @override
  String get additionalInformation => 'Informacion shtesë';

  @override
  String get addToFavorites => 'Shto te të preferuarat';

  @override
  String get removeFromFavorites => 'Hiq nga të preferuarat';

  @override
  String get addedToFavorites => 'U shtua te të preferuarat';

  @override
  String get removedFromFavorites => 'U hoq nga të preferuarat';

  @override
  String get copiedToClipboard => 'U kopjua në kujtesë';

  @override
  String get contactCopiedToClipboard => 'Kontakti u kopjua në kujtesë';

  @override
  String get firstName => 'Emri';

  @override
  String get lastName => 'Mbiemri';

  @override
  String get phone => 'Telefoni';

  @override
  String get email => 'Email';

  @override
  String get address => 'Adresa';

  @override
  String get website => 'Faqja e internetit';

  @override
  String get company => 'Kompania';

  @override
  String get jobTitle => 'Pozicioni';

  @override
  String get category => 'Kategoria';

  @override
  String get categories => 'Kategoritë';

  @override
  String get notes => 'Shënime';

  @override
  String get saveContact => 'Ruaj kontaktin';

  @override
  String get saveChanges => 'Ruaj ndryshimet';

  @override
  String get savingContact => 'Duke ruajtur kontaktin...';

  @override
  String get savingChanges => 'Duke ruajtur ndryshimet...';

  @override
  String get firstNameRequired => 'Emri është i detyrueshëm';

  @override
  String get invalidEmail => 'Ju lutemi vendosni një email të vlefshëm';

  @override
  String get invalidWebsite =>
      'Ju lutemi vendosni një faqe interneti të vlefshme';

  @override
  String get contactUpdated => 'Kontakti u përditësua';

  @override
  String get contactSaved => 'Kontakti u ruajt';

  @override
  String get failedToSaveContact => 'Kontakti nuk mund të ruhej';

  @override
  String get deleteContact => 'Fshi kontaktin';

  @override
  String confirmDeleteContact(Object name) {
    return 'Jeni i sigurt që doni të fshini $name?';
  }

  @override
  String get searchTags => 'Kërko etiketa...';

  @override
  String get createTag => 'Krijo etiketë';

  @override
  String get editTag => 'Ndrysho etiketën';

  @override
  String get tagName => 'Emri i etiketës';

  @override
  String get enterTagName => 'Vendos emrin e etiketës';

  @override
  String get tagNameRequired => 'Emri i etiketës është i detyrueshëm';

  @override
  String get tagNameTooLong =>
      'Emri i etiketës duhet të ketë 50 karaktere ose më pak';

  @override
  String get color => 'Ngjyra';

  @override
  String get tagPreview => 'Pamje paraprake e etiketës';

  @override
  String get update => 'Përditëso';

  @override
  String tagCreated(Object name) {
    return 'Etiketa \"$name\" u krijua';
  }

  @override
  String tagUpdated(Object name) {
    return 'Etiketa \"$name\" u përditësua';
  }

  @override
  String tagDeleted(Object name) {
    return 'Etiketa \"$name\" u fshi';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Etiketa nuk mund të krijohej: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Etiketa nuk mund të përditësohej: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Etiketa nuk mund të fshihej: $error';
  }

  @override
  String get deleteTag => 'Fshi etiketën';

  @override
  String confirmDeleteTag(Object name) {
    return 'Jeni i sigurt që doni të fshini \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakte',
      one: '1 kontakt',
    );
    return 'Kjo etiketë përdoret nga $_temp0. Ajo do të hiqet nga të gjitha kontaktet.';
  }

  @override
  String get noTagsYet => 'Ende nuk ka etiketa';

  @override
  String get noTagsFound => 'Nuk u gjetën etiketa';

  @override
  String get createFirstTag =>
      'Krijoni etiketën e parë për të organizuar kontaktet';

  @override
  String get tryDifferentSearch => 'Provoni një term tjetër kërkimi';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontakte',
      one: '1 kontakt',
      zero: '0 kontakte',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Kërko ose krijo etiketa';

  @override
  String get selectedTags => 'Etiketat e zgjedhura';

  @override
  String get availableTags => 'Etiketat e disponueshme';

  @override
  String createTagNamed(Object name) {
    return 'Krijo \"$name\"';
  }

  @override
  String get categoryPersonal => 'Personale';

  @override
  String get categoryWork => 'Punë';

  @override
  String get categoryFamily => 'Familje';

  @override
  String get categoryFriends => 'Miq';

  @override
  String get categoryBusiness => 'Biznes';

  @override
  String get xlsxExportStylePremium => 'Stili i eksportit XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standard i çelët';

  @override
  String get xlsxStyleDarkMode => 'Modaliteti i errët';

  @override
  String get xlsxStyleCorporateBlue => 'Blu korporative';

  @override
  String get xlsxStyleEmeraldGreen => 'Jeshile smeraldi';

  @override
  String get xlsxStyleMidnightPurple => 'Vjollcë mesnate';

  @override
  String get xlsxStyleOceanTeal => 'Teal oqeani';

  @override
  String get xlsxStyleRoseGold => 'Ar rozë';

  @override
  String get exportContactsDialog =>
      'NetBase do të ruajë një skedar Excel (.xlsx) në:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nSkedari përmban fletët Contacts dhe Tags.';

  @override
  String get importContactsDialog =>
      'Importoni skedarin më të ri Excel (.xlsx) nga dosja lokale NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nMund të zgjidhni edhe manualisht një skedar specifik XLSX.';

  @override
  String get exportingContacts => 'Duke eksportuar kontaktet...';

  @override
  String get importingContacts => 'Duke importuar kontaktet...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontaktet u eksportuan në $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Eksporti dështoi: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Importi dështoi: $error';
  }

  @override
  String get importResults => 'Rezultatet e importit';

  @override
  String totalContactsProcessed(int count) {
    return 'Kontaktet e përpunuara gjithsej: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'U importuan me sukses: $count';
  }

  @override
  String errors(int count) {
    return 'Gabime: $count';
  }

  @override
  String get errorDetails => 'Detajet e gabimit:';

  @override
  String andMoreErrors(int count) {
    return '... dhe $count gabime të tjera';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importi përfundoi: $success/$total kontakte u importuan';
  }
}
