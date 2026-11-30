// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Icelandic (`is`).
class AppLocalizationsIs extends AppLocalizations {
  AppLocalizationsIs([String locale = 'is']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Heim';

  @override
  String get addContact => 'Bæta við tengilið';

  @override
  String get editContact => 'Breyta tengilið';

  @override
  String get tags => 'Merki';

  @override
  String get settings => 'Stillingar';

  @override
  String get appearance => 'Útlit';

  @override
  String get language => 'Tungumál';

  @override
  String get systemDefault => 'Sjálfgefið kerfistungumál';

  @override
  String get followsDeviceLanguage => 'Notar tungumál tækisins';

  @override
  String get darkMode => 'Dökk stilling';

  @override
  String get enabled => 'Virkt';

  @override
  String get disabled => 'Óvirkt';

  @override
  String get xlsxExportStyle => 'Útlitsstíll XLSX-útflutnings';

  @override
  String get premiumAppearance => 'Premium-útlit';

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
  String get connectGoogleDrive => 'Tengja Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Búa til afritsskrá og virkja sjálfvirkt afrit';

  @override
  String get googleDriveError => 'Google Drive-villa';

  @override
  String get googleDriveConnected => 'Google Drive tengt';

  @override
  String get connectedAccount => 'Tengdur reikningur';

  @override
  String get autoBackup => 'Sjálfvirkt afrit';

  @override
  String get backupNow => 'Taka afrit núna';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Vista núverandi XLSX-skrá á Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Endurheimta úr Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Flytja inn nýjustu XLSX-skrána úr Google Drive';

  @override
  String get disconnectGoogleDrive => 'Aftengja Google Drive';

  @override
  String get turnsOffAutoBackup => 'Slekkur á sjálfvirku afriti í þessu tæki';

  @override
  String get lastDriveWarning => 'Síðasta Google Drive-viðvörun';

  @override
  String get dataManagement => 'Gagnastjórnun';

  @override
  String get exportContacts => 'Flytja út tengiliði';

  @override
  String get importContacts => 'Flytja inn tengiliði';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Vista XLSX í staðbundna NetBase-möppu';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Flytja inn nýjustu XLSX-skrána úr NetBase-möppunni';

  @override
  String get statistics => 'Tölfræði';

  @override
  String get totalContacts => 'Tengiliðir alls';

  @override
  String get favoriteContacts => 'Uppáhaldstengiliðir';

  @override
  String get totalTags => 'Merki alls';

  @override
  String get about => 'Um forritið';

  @override
  String get appVersion => 'Útgáfa forrits';

  @override
  String get privacyPolicy => 'Persónuverndarstefna';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Hjálp og aðstoð';

  @override
  String get privacyPolicyBody =>
      'Persónuverndarstefna NetBase\n\n1. Gagnasöfnun\nNetBase vistar tengiliðaupplýsingar þínar staðbundið í tækinu þínu. Við söfnum ekki né sendum persónugögnin þín til ytri netþjóna.\n\n2. Geymsla gagna\nÖll tengiliðagögn eru vistuð staðbundið í SQLite-gagnagrunni. Valfrjálst Google Drive-afrit krefst skýrs samþykkis þíns.\n\n3. Heimildir\nForritið gæti beðið um heimildir fyrir tengiliðum, geymslu og myndavél til að veita fulla virkni.\n\n4. Þjónustur þriðja aðila\nSamþætting við Google Drive er valfrjáls og fylgir persónuverndarstefnu Google.';

  @override
  String get helpAndSupportBody =>
      'NetBase-hjálp\n\nAð byrja:\n• Ýttu á + hnappinn til að bæta við fyrsta tengiliðnum\n• Notaðu merki til að skipuleggja tengiliði eftir áhugamálum eða hópum\n• Strjúktu til vinstri á tengilið til að merkja hann sem uppáhald\n• Strjúktu til hægri til að eyða tengilið\n\nEiginleikar:\n• Leitaðu að tengiliðum eftir nafni, tölvupósti eða símanúmeri\n• Síaðu eftir flokkum og merkjum\n• Stuðningur við dökkt og ljóst þema\n• Staðbundin gagnageymsla fyrir meiri persónuvernd\n\nÞarftu meiri hjálp?\nHafðu samband við okkur á pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Hætta við';

  @override
  String get ok => 'Í lagi';

  @override
  String get delete => 'Eyða';

  @override
  String get close => 'Loka';

  @override
  String get edit => 'Breyta';

  @override
  String get share => 'Deila';

  @override
  String get save => 'Vista';

  @override
  String get retry => 'Reyna aftur';

  @override
  String get undo => 'Afturkalla';

  @override
  String get favorite => 'Uppáhald';

  @override
  String get unfavorite => 'Fjarlægja úr uppáhaldi';

  @override
  String get chooseFile => 'Velja skrá';

  @override
  String get importLatest => 'Flytja inn nýjustu';

  @override
  String get export => 'Flytja út';

  @override
  String get import => 'Flytja inn';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tengiliðir',
      one: '1 tengiliður',
      zero: '0 tengiliðir',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Leita í tengiliðum...';

  @override
  String get clearSearch => 'Hreinsa leit';

  @override
  String get showAllContacts => 'Sýna alla tengiliði';

  @override
  String get showFavoritesOnly => 'Sýna aðeins uppáhald';

  @override
  String get errorLoadingContacts => 'Villa við að hlaða tengiliðum';

  @override
  String get noContactsFound => 'Engir tengiliðir fundust';

  @override
  String get noContactsYet => 'Engir tengiliðir enn';

  @override
  String get tryAdjustingFilters => 'Prófaðu að breyta síunum';

  @override
  String get addFirstContactToStart =>
      'Bættu við fyrsta tengiliðnum til að byrja';

  @override
  String contactDeleted(Object name) {
    return '$name eytt';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name uppfærður',
        'false': '$name bætt við',
        'other': '$name bætt við',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Mistókst að uppfæra tengilið: $error',
        'false': 'Mistókst að bæta við tengilið: $error',
        'other': 'Mistókst að vista tengilið: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Grunnupplýsingar';

  @override
  String get contactInformation => 'Tengiliðaupplýsingar';

  @override
  String get socialMedia => 'Samfélagsmiðlar';

  @override
  String get noSocialLinksAdded => 'Engum samfélagsmiðlatenglum bætt við';

  @override
  String get addSocialLink => 'Bæta við samfélagsmiðlatengli';

  @override
  String get editSocialLink => 'Breyta samfélagsmiðlatengli';

  @override
  String get platform => 'Vettvangur';

  @override
  String get customPlatformName => 'Sérsniðið heiti vettvangs';

  @override
  String get profileUrl => 'Slóð á prófíl';

  @override
  String get urlCannotBeEmpty => 'Slóð má ekki vera tóm';

  @override
  String get other => 'Annað';

  @override
  String get workInformation => 'Vinnuupplýsingar';

  @override
  String get organization => 'Stofnun';

  @override
  String get additionalInformation => 'Viðbótarupplýsingar';

  @override
  String get addToFavorites => 'Bæta í uppáhald';

  @override
  String get removeFromFavorites => 'Fjarlægja úr uppáhaldi';

  @override
  String get addedToFavorites => 'Bætt við uppáhald';

  @override
  String get removedFromFavorites => 'Fjarlægt úr uppáhaldi';

  @override
  String get copiedToClipboard => 'Afritað á klemmuspjald';

  @override
  String get contactCopiedToClipboard => 'Tengiliður afritaður á klemmuspjald';

  @override
  String get firstName => 'Fornafn';

  @override
  String get lastName => 'Eftirnafn';

  @override
  String get phone => 'Sími';

  @override
  String get email => 'Tölvupóstur';

  @override
  String get address => 'Heimilisfang';

  @override
  String get website => 'Vefsíða';

  @override
  String get company => 'Fyrirtæki';

  @override
  String get jobTitle => 'Starfsheiti';

  @override
  String get category => 'Flokkur';

  @override
  String get categories => 'Flokkar';

  @override
  String get notes => 'Athugasemdir';

  @override
  String get saveContact => 'Vista tengilið';

  @override
  String get saveChanges => 'Vista breytingar';

  @override
  String get savingContact => 'Vista tengilið...';

  @override
  String get savingChanges => 'Vista breytingar...';

  @override
  String get firstNameRequired => 'Fornafn er áskilið';

  @override
  String get invalidEmail => 'Sláðu inn gilt netfang';

  @override
  String get invalidWebsite => 'Sláðu inn gilda vefsíðu';

  @override
  String get contactUpdated => 'Tengiliður uppfærður';

  @override
  String get contactSaved => 'Tengiliður vistaður';

  @override
  String get failedToSaveContact => 'Mistókst að vista tengilið';

  @override
  String get deleteContact => 'Eyða tengilið';

  @override
  String confirmDeleteContact(Object name) {
    return 'Ertu viss um að þú viljir eyða $name?';
  }

  @override
  String get searchTags => 'Leita í merkjum...';

  @override
  String get createTag => 'Búa til merki';

  @override
  String get editTag => 'Breyta merki';

  @override
  String get tagName => 'Heiti merkis';

  @override
  String get enterTagName => 'Sláðu inn heiti merkis';

  @override
  String get tagNameRequired => 'Heiti merkis er áskilið';

  @override
  String get tagNameTooLong => 'Heiti merkis má vera að hámarki 50 stafir';

  @override
  String get color => 'Litur';

  @override
  String get tagPreview => 'Forskoðun merkis';

  @override
  String get update => 'Uppfæra';

  @override
  String tagCreated(Object name) {
    return 'Merkið „$name“ var búið til';
  }

  @override
  String tagUpdated(Object name) {
    return 'Merkið „$name“ var uppfært';
  }

  @override
  String tagDeleted(Object name) {
    return 'Merkinu „$name“ var eytt';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Mistókst að búa til merki: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Mistókst að uppfæra merki: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Mistókst að eyða merki: $error';
  }

  @override
  String get deleteTag => 'Eyða merki';

  @override
  String confirmDeleteTag(Object name) {
    return 'Ertu viss um að þú viljir eyða „$name“?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tengiliðum',
      one: '1 tengilið',
    );
    return 'Þetta merki er notað af $_temp0. Það verður fjarlægt úr öllum tengiliðum.';
  }

  @override
  String get noTagsYet => 'Engin merki enn';

  @override
  String get noTagsFound => 'Engin merki fundust';

  @override
  String get createFirstTag =>
      'Búðu til fyrsta merkið til að skipuleggja tengiliði';

  @override
  String get tryDifferentSearch => 'Prófaðu annað leitarorð';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tengiliðir',
      one: '1 tengiliður',
      zero: '0 tengiliðir',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Leita að eða búa til merki';

  @override
  String get selectedTags => 'Valin merki';

  @override
  String get availableTags => 'Tiltæk merki';

  @override
  String createTagNamed(Object name) {
    return 'Búa til „$name“';
  }

  @override
  String get categoryPersonal => 'Persónulegt';

  @override
  String get categoryWork => 'Vinna';

  @override
  String get categoryFamily => 'Fjölskylda';

  @override
  String get categoryFriends => 'Vinir';

  @override
  String get categoryBusiness => 'Viðskipti';

  @override
  String get xlsxExportStylePremium => 'Útlitsstíll XLSX-útflutnings (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Staðlað ljóst';

  @override
  String get xlsxStyleDarkMode => 'Dökk stilling';

  @override
  String get xlsxStyleCorporateBlue => 'Fyrirtækjablár';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragðsgrænn';

  @override
  String get xlsxStyleMidnightPurple => 'Miðnæturfjólublár';

  @override
  String get xlsxStyleOceanTeal => 'Hafblárgrænn';

  @override
  String get xlsxStyleRoseGold => 'Rósagull';

  @override
  String get exportContactsDialog =>
      'NetBase vistar Excel-skrá (.xlsx) á:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nSkráin inniheldur blöðin Contacts og Tags.';

  @override
  String get importContactsDialog =>
      'Flytja inn nýjustu Excel-skrána (.xlsx) úr staðbundnu NetBase-möppunni.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nÞú getur einnig valið ákveðna XLSX-skrá handvirkt.';

  @override
  String get exportingContacts => 'Flyt út tengiliði...';

  @override
  String get importingContacts => 'Flyt inn tengiliði...';

  @override
  String contactsExportedTo(Object path) {
    return 'Tengiliðir fluttir út í $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Útflutningur mistókst: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Innflutningur mistókst: $error';
  }

  @override
  String get importResults => 'Niðurstöður innflutnings';

  @override
  String totalContactsProcessed(int count) {
    return 'Tengiliðir unnir alls: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Tókst að flytja inn: $count';
  }

  @override
  String errors(int count) {
    return 'Villur: $count';
  }

  @override
  String get errorDetails => 'Upplýsingar um villur:';

  @override
  String andMoreErrors(int count) {
    return '... og $count villur til viðbótar';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Innflutningi lokið: $success/$total tengiliðir fluttir inn';
  }
}
