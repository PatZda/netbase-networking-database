// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Irish (`ga`).
class AppLocalizationsGa extends AppLocalizations {
  AppLocalizationsGa([String locale = 'ga']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Baile';

  @override
  String get addContact => 'Cuir teagmhálaí leis';

  @override
  String get editContact => 'Cuir teagmhálaí in eagar';

  @override
  String get tags => 'Clibeanna';

  @override
  String get settings => 'Socruithe';

  @override
  String get appearance => 'Cuma';

  @override
  String get language => 'Teanga';

  @override
  String get systemDefault => 'Réamhshocrú an chórais';

  @override
  String get followsDeviceLanguage => 'Úsáideann teanga do ghléis';

  @override
  String get darkMode => 'Mód Dorcha';

  @override
  String get enabled => 'Cumasaithe';

  @override
  String get disabled => 'Díchumasaithe';

  @override
  String get xlsxExportStyle => 'Stíl easpórtála XLSX';

  @override
  String get premiumAppearance => 'Cuma phréimhe';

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
  String get connectGoogleDrive => 'Ceangail Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Cruthaigh comhad cúltaca agus cumasaigh Cúltaca Uathoibríoch';

  @override
  String get googleDriveError => 'Earráid Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive ceangailte';

  @override
  String get connectedAccount => 'Cuntas ceangailte';

  @override
  String get autoBackup => 'Cúltaca Uathoibríoch';

  @override
  String get backupNow => 'Déan cúltaca anois';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Sábháil an XLSX reatha ar Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Athchóirigh ó Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Iompórtáil an XLSX is déanaí ó Google Drive';

  @override
  String get disconnectGoogleDrive => 'Dícheangail Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Múchann sé Cúltaca Uathoibríoch ar an ngléas seo';

  @override
  String get lastDriveWarning => 'Rabhadh Drive deireanach';

  @override
  String get dataManagement => 'Bainistíocht Sonraí';

  @override
  String get exportContacts => 'Easpórtáil Teagmhálaithe';

  @override
  String get importContacts => 'Iompórtáil Teagmhálaithe';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Sábháil XLSX i bhfillteán áitiúil NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Iompórtáil an XLSX is déanaí ó fhillteán NetBase';

  @override
  String get statistics => 'Staitisticí';

  @override
  String get totalContacts => 'Teagmhálaithe san iomlán';

  @override
  String get favoriteContacts => 'Teagmhálaithe is ansa leat';

  @override
  String get totalTags => 'Clibeanna san iomlán';

  @override
  String get about => 'Maidir leis';

  @override
  String get appVersion => 'Leagan an aip';

  @override
  String get privacyPolicy => 'Polasaí Príobháideachais';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Cabhair agus Tacaíocht';

  @override
  String get privacyPolicyBody =>
      'Polasaí Príobháideachais NetBase\n\n1. Bailiú Sonraí\nStórálann NetBase d\'fhaisnéis teagmhála go háitiúil ar do ghléas. Ní bhailímid ná ní sheolaimid do shonraí pearsanta chuig freastalaithe seachtracha.\n\n2. Stóráil Sonraí\nStóráiltear gach sonra teagmhála go háitiúil i mbunachar SQLite. Teastaíonn do thoiliú soiléir le cúltaca roghnach Google Drive.\n\n3. Ceadanna\nD\'fhéadfadh an aip ceadanna a iarraidh do theagmhálaithe, stóráil agus ceamara chun feidhmiúlacht iomlán a sholáthar.\n\n4. Seirbhísí Tríú Páirtí\nTá comhtháthú Google Drive roghnach agus leanann sé polasaí príobháideachais Google.';

  @override
  String get helpAndSupportBody =>
      'Cabhair NetBase\n\nAg tosú:\n• Tapáil an cnaipe + chun do chéad teagmhálaí a chur leis\n• Úsáid clibeanna chun teagmhálaithe a eagrú de réir spéiseanna nó grúpaí\n• Svaidhpeáil ar chlé ar theagmhálaí chun é a mharcáil mar cheann is ansa leat\n• Svaidhpeáil ar dheis chun teagmhálaithe a scriosadh\n\nGnéithe:\n• Cuardaigh teagmhálaithe de réir ainm, ríomhphoist nó fóin\n• Scag de réir catagóirí agus clibeanna\n• Tacaíocht do théama dorcha agus geal\n• Stóráil sonraí áitiúil ar mhaithe le príobháideachas\n\nTuilleadh cabhrach uait?\nDéan teagmháil linn ag pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Cealaigh';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Scrios';

  @override
  String get close => 'Dún';

  @override
  String get edit => 'Cuir in eagar';

  @override
  String get share => 'Comhroinn';

  @override
  String get save => 'Sábháil';

  @override
  String get retry => 'Bain triail eile as';

  @override
  String get undo => 'Cealaigh';

  @override
  String get favorite => 'Is ansa leat';

  @override
  String get unfavorite => 'Bain ó na cinn is ansa leat';

  @override
  String get chooseFile => 'Roghnaigh comhad';

  @override
  String get importLatest => 'Iompórtáil an ceann is déanaí';

  @override
  String get export => 'Easpórtáil';

  @override
  String get import => 'Iompórtáil';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teagmhálaí',
      one: '1 teagmhálaí',
      zero: '0 teagmhálaí',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Cuardaigh teagmhálaithe...';

  @override
  String get clearSearch => 'Glan cuardach';

  @override
  String get showAllContacts => 'Taispeáin gach teagmhálaí';

  @override
  String get showFavoritesOnly => 'Taispeáin na cinn is ansa leat amháin';

  @override
  String get errorLoadingContacts => 'Earráid agus teagmhálaithe á luchtú';

  @override
  String get noContactsFound => 'Níor aimsíodh teagmhálaithe';

  @override
  String get noContactsYet => 'Níl aon teagmhálaí ann fós';

  @override
  String get tryAdjustingFilters => 'Bain triail as na scagairí a athrú';

  @override
  String get addFirstContactToStart =>
      'Cuir do chéad teagmhálaí leis chun tosú';

  @override
  String contactDeleted(Object name) {
    return 'Scriosadh $name';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Nuashonraíodh $name',
        'false': 'Cuireadh $name leis',
        'other': 'Cuireadh $name leis',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Theip ar nuashonrú an teagmhálaí: $error',
        'false': 'Theip ar chur leis an teagmhálaí: $error',
        'other': 'Theip ar shábháil an teagmhálaí: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Bunfhaisnéis';

  @override
  String get contactInformation => 'Faisnéis Teagmhála';

  @override
  String get socialMedia => 'Na Meáin Shóisialta';

  @override
  String get noSocialLinksAdded => 'Níor cuireadh aon nasc sóisialta leis';

  @override
  String get addSocialLink => 'Cuir nasc sóisialta leis';

  @override
  String get editSocialLink => 'Cuir nasc sóisialta in eagar';

  @override
  String get platform => 'Ardán';

  @override
  String get customPlatformName => 'Ainm saincheaptha ardáin';

  @override
  String get profileUrl => 'URL próifíle';

  @override
  String get urlCannotBeEmpty => 'Ní féidir leis an URL a bheith folamh';

  @override
  String get other => 'Eile';

  @override
  String get workInformation => 'Faisnéis Oibre';

  @override
  String get organization => 'Eagraíocht';

  @override
  String get additionalInformation => 'Faisnéis Bhreise';

  @override
  String get addToFavorites => 'Cuir leis na cinn is ansa leat';

  @override
  String get removeFromFavorites => 'Bain ó na cinn is ansa leat';

  @override
  String get addedToFavorites => 'Curtha leis na cinn is ansa leat';

  @override
  String get removedFromFavorites => 'Bainte ó na cinn is ansa leat';

  @override
  String get copiedToClipboard => 'Cóipeáilte chuig an ngearrthaisce';

  @override
  String get contactCopiedToClipboard =>
      'Cóipeáladh an teagmhálaí chuig an ngearrthaisce';

  @override
  String get firstName => 'Céadainm';

  @override
  String get lastName => 'Sloinne';

  @override
  String get phone => 'Fón';

  @override
  String get email => 'Ríomhphost';

  @override
  String get address => 'Seoladh';

  @override
  String get website => 'Suíomh gréasáin';

  @override
  String get company => 'Cuideachta';

  @override
  String get jobTitle => 'Teideal poist';

  @override
  String get category => 'Catagóir';

  @override
  String get categories => 'Catagóirí';

  @override
  String get notes => 'Nótaí';

  @override
  String get saveContact => 'Sábháil teagmhálaí';

  @override
  String get saveChanges => 'Sábháil athruithe';

  @override
  String get savingContact => 'Teagmhálaí á shábháil...';

  @override
  String get savingChanges => 'Athruithe á sábháil...';

  @override
  String get firstNameRequired => 'Tá céadainm riachtanach';

  @override
  String get invalidEmail => 'Cuir isteach ríomhphost bailí';

  @override
  String get invalidWebsite => 'Cuir isteach suíomh gréasáin bailí';

  @override
  String get contactUpdated => 'Nuashonraíodh an teagmhálaí';

  @override
  String get contactSaved => 'Sábháladh an teagmhálaí';

  @override
  String get failedToSaveContact => 'Theip ar shábháil an teagmhálaí';

  @override
  String get deleteContact => 'Scrios teagmhálaí';

  @override
  String confirmDeleteContact(Object name) {
    return 'An bhfuil tú cinnte gur mhaith leat $name a scriosadh?';
  }

  @override
  String get searchTags => 'Cuardaigh clibeanna...';

  @override
  String get createTag => 'Cruthaigh clib';

  @override
  String get editTag => 'Cuir clib in eagar';

  @override
  String get tagName => 'Ainm clibe';

  @override
  String get enterTagName => 'Cuir isteach ainm clibe';

  @override
  String get tagNameRequired => 'Tá ainm clibe riachtanach';

  @override
  String get tagNameTooLong =>
      'Ní mór ainm clibe a bheith 50 carachtar nó níos lú';

  @override
  String get color => 'Dath';

  @override
  String get tagPreview => 'Réamhamharc clibe';

  @override
  String get update => 'Nuashonraigh';

  @override
  String tagCreated(Object name) {
    return 'Cruthaíodh an chlib \"$name\"';
  }

  @override
  String tagUpdated(Object name) {
    return 'Nuashonraíodh an chlib \"$name\"';
  }

  @override
  String tagDeleted(Object name) {
    return 'Scriosadh an chlib \"$name\"';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Theip ar chruthú na clibe: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Theip ar nuashonrú na clibe: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Theip ar scriosadh na clibe: $error';
  }

  @override
  String get deleteTag => 'Scrios clib';

  @override
  String confirmDeleteTag(Object name) {
    return 'An bhfuil tú cinnte gur mhaith leat \"$name\" a scriosadh?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teagmhálaí',
      one: '1 teagmhálaí',
    );
    return 'Tá an chlib seo in úsáid ag $_temp0. Bainfear í de gach teagmhálaí.';
  }

  @override
  String get noTagsYet => 'Níl aon chlib ann fós';

  @override
  String get noTagsFound => 'Níor aimsíodh clibeanna';

  @override
  String get createFirstTag =>
      'Cruthaigh do chéad chlib chun teagmhálaithe a eagrú';

  @override
  String get tryDifferentSearch => 'Bain triail as téarma cuardaigh eile';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teagmhálaí',
      one: '1 teagmhálaí',
      zero: '0 teagmhálaí',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Cuardaigh nó cruthaigh clibeanna';

  @override
  String get selectedTags => 'Clibeanna roghnaithe';

  @override
  String get availableTags => 'Clibeanna ar fáil';

  @override
  String createTagNamed(Object name) {
    return 'Cruthaigh \"$name\"';
  }

  @override
  String get categoryPersonal => 'Pearsanta';

  @override
  String get categoryWork => 'Obair';

  @override
  String get categoryFamily => 'Teaghlach';

  @override
  String get categoryFriends => 'Cairde';

  @override
  String get categoryBusiness => 'Gnó';

  @override
  String get xlsxExportStylePremium => 'Stíl easpórtála XLSX (Préimh)';

  @override
  String get xlsxStyleStandardLight => 'Solas Caighdeánach';

  @override
  String get xlsxStyleDarkMode => 'Mód Dorcha';

  @override
  String get xlsxStyleCorporateBlue => 'Gorm Corparáideach';

  @override
  String get xlsxStyleEmeraldGreen => 'Glas Smaragaid';

  @override
  String get xlsxStyleMidnightPurple => 'Corcra Meán Oíche';

  @override
  String get xlsxStyleOceanTeal => 'Teal Aigéin';

  @override
  String get xlsxStyleRoseGold => 'Ór Rós';

  @override
  String get exportContactsDialog =>
      'Sábhálfaidh NetBase comhad Excel (.xlsx) chuig:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nTá bileoga Contacts agus Tags sa chomhad.';

  @override
  String get importContactsDialog =>
      'Iompórtáil an comhad Excel (.xlsx) is déanaí ón bhfillteán áitiúil NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nIs féidir leat comhad XLSX ar leith a roghnú de láimh freisin.';

  @override
  String get exportingContacts => 'Teagmhálaithe á n-easpórtáil...';

  @override
  String get importingContacts => 'Teagmhálaithe á n-iompórtáil...';

  @override
  String contactsExportedTo(Object path) {
    return 'Easpórtáladh teagmhálaithe chuig $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Theip ar easpórtáil: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Theip ar iompórtáil: $error';
  }

  @override
  String get importResults => 'Torthaí Iompórtála';

  @override
  String totalContactsProcessed(int count) {
    return 'Teagmhálaithe próiseáilte san iomlán: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Iompórtáladh go rathúil: $count';
  }

  @override
  String errors(int count) {
    return 'Earráidí: $count';
  }

  @override
  String get errorDetails => 'Sonraí earráide:';

  @override
  String andMoreErrors(int count) {
    return '... agus $count earráid eile';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Iompórtáil críochnaithe: iompórtáladh $success/$total teagmhálaí';
  }
}
