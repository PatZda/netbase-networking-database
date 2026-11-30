// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Domů';

  @override
  String get addContact => 'Přidat kontakt';

  @override
  String get editContact => 'Upravit kontakt';

  @override
  String get tags => 'Štítky';

  @override
  String get settings => 'Nastavení';

  @override
  String get appearance => 'Vzhled';

  @override
  String get language => 'Jazyk';

  @override
  String get systemDefault => 'Podle systému';

  @override
  String get followsDeviceLanguage => 'Používá jazyk zařízení';

  @override
  String get darkMode => 'Tmavý režim';

  @override
  String get enabled => 'Zapnuto';

  @override
  String get disabled => 'Vypnuto';

  @override
  String get xlsxExportStyle => 'Styl exportu XLSX';

  @override
  String get premiumAppearance => 'Prémiový vzhled';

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
  String get connectGoogleDrive => 'Připojit Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Vytvořit zálohu a zapnout automatické zálohování';

  @override
  String get googleDriveError => 'Chyba Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive připojen';

  @override
  String get connectedAccount => 'Připojený účet';

  @override
  String get autoBackup => 'Automatické zálohování';

  @override
  String get backupNow => 'Zálohovat nyní';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Uložit aktuální XLSX na Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Obnovit z Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importovat nejnovější XLSX z Google Drive';

  @override
  String get disconnectGoogleDrive => 'Odpojit Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Vypne automatické zálohování na tomto zařízení';

  @override
  String get lastDriveWarning => 'Poslední upozornění Drive';

  @override
  String get dataManagement => 'Správa dat';

  @override
  String get exportContacts => 'Exportovat kontakty';

  @override
  String get importContacts => 'Importovat kontakty';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Uložit XLSX do místní složky NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importovat nejnovější XLSX ze složky NetBase';

  @override
  String get statistics => 'Statistiky';

  @override
  String get totalContacts => 'Celkem kontaktů';

  @override
  String get favoriteContacts => 'Oblíbené kontakty';

  @override
  String get totalTags => 'Celkem štítků';

  @override
  String get about => 'O aplikaci';

  @override
  String get appVersion => 'Verze aplikace';

  @override
  String get privacyPolicy => 'Zásady ochrany soukromí';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Nápověda a podpora';

  @override
  String get privacyPolicyBody =>
      'Zásady ochrany soukromí NetBase\n\n1. Shromažďování dat\nNetBase ukládá informace o vašich kontaktech lokálně ve vašem zařízení. Vaše osobní údaje neshromažďujeme ani neposíláme na externí servery.\n\n2. Ukládání dat\nVšechna kontaktní data jsou uložena lokálně v databázi SQLite. Volitelná záloha na Google Drive vyžaduje váš výslovný souhlas.\n\n3. Oprávnění\nAplikace může požádat o oprávnění ke kontaktům, úložišti a fotoaparátu, aby mohla poskytovat všechny funkce.\n\n4. Služby třetích stran\nIntegrace s Google Drive je volitelná a řídí se zásadami ochrany soukromí společnosti Google.';

  @override
  String get helpAndSupportBody =>
      'Nápověda NetBase\n\nZačínáme:\n• Klepněte na tlačítko + a přidejte první kontakt\n• Používejte štítky k organizaci kontaktů podle zájmů nebo skupin\n• Přejetím kontaktu doleva ho označíte jako oblíbený\n• Přejetím kontaktu doprava ho smažete\n\nFunkce:\n• Vyhledávání kontaktů podle jména, e-mailu nebo telefonu\n• Filtrování podle kategorií a štítků\n• Podpora tmavého a světlého motivu\n• Lokální ukládání dat pro větší soukromí\n\nPotřebujete další pomoc?\nNapište nám na pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Zrušit';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Smazat';

  @override
  String get close => 'Zavřít';

  @override
  String get edit => 'Upravit';

  @override
  String get share => 'Sdílet';

  @override
  String get save => 'Uložit';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get undo => 'Zpět';

  @override
  String get favorite => 'Oblíbené';

  @override
  String get unfavorite => 'Odebrat z oblíbených';

  @override
  String get chooseFile => 'Vybrat soubor';

  @override
  String get importLatest => 'Importovat nejnovější';

  @override
  String get export => 'Exportovat';

  @override
  String get import => 'Importovat';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktů',
      few: '$count kontakty',
      one: '1 kontakt',
      zero: '0 kontaktů',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Hledat kontakty...';

  @override
  String get clearSearch => 'Vymazat hledání';

  @override
  String get showAllContacts => 'Zobrazit všechny kontakty';

  @override
  String get showFavoritesOnly => 'Zobrazit jen oblíbené';

  @override
  String get errorLoadingContacts => 'Chyba při načítání kontaktů';

  @override
  String get noContactsFound => 'Nebyly nalezeny žádné kontakty';

  @override
  String get noContactsYet => 'Zatím žádné kontakty';

  @override
  String get tryAdjustingFilters => 'Zkuste upravit filtry';

  @override
  String get addFirstContactToStart => 'Začněte přidáním prvního kontaktu';

  @override
  String contactDeleted(Object name) {
    return '$name smazán';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name aktualizován',
        'false': '$name úspěšně přidán',
        'other': '$name uložen',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kontakt se nepodařilo aktualizovat: $error',
        'false': 'Kontakt se nepodařilo přidat: $error',
        'other': 'Kontakt se nepodařilo uložit: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Základní informace';

  @override
  String get contactInformation => 'Kontaktní údaje';

  @override
  String get socialMedia => 'Sociální sítě';

  @override
  String get noSocialLinksAdded =>
      'Nejsou přidány žádné odkazy na sociální sítě';

  @override
  String get addSocialLink => 'Přidat odkaz na sociální síť';

  @override
  String get editSocialLink => 'Upravit odkaz na sociální síť';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Vlastní název platformy';

  @override
  String get profileUrl => 'URL profilu';

  @override
  String get urlCannotBeEmpty => 'URL nesmí být prázdné';

  @override
  String get other => 'Jiné';

  @override
  String get workInformation => 'Pracovní informace';

  @override
  String get organization => 'Organizace';

  @override
  String get additionalInformation => 'Další informace';

  @override
  String get addToFavorites => 'Přidat do oblíbených';

  @override
  String get removeFromFavorites => 'Odebrat z oblíbených';

  @override
  String get addedToFavorites => 'Přidáno do oblíbených';

  @override
  String get removedFromFavorites => 'Odebráno z oblíbených';

  @override
  String get copiedToClipboard => 'Zkopírováno do schránky';

  @override
  String get contactCopiedToClipboard => 'Kontakt zkopírován do schránky';

  @override
  String get firstName => 'Jméno';

  @override
  String get lastName => 'Příjmení';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-mail';

  @override
  String get address => 'Adresa';

  @override
  String get website => 'Web';

  @override
  String get company => 'Firma';

  @override
  String get jobTitle => 'Pozice';

  @override
  String get category => 'Kategorie';

  @override
  String get categories => 'Kategorie';

  @override
  String get notes => 'Poznámky';

  @override
  String get saveContact => 'Uložit kontakt';

  @override
  String get saveChanges => 'Uložit změny';

  @override
  String get savingContact => 'Ukládání kontaktu...';

  @override
  String get savingChanges => 'Ukládání změn...';

  @override
  String get firstNameRequired => 'Jméno je povinné';

  @override
  String get invalidEmail => 'Zadejte platný e-mail';

  @override
  String get invalidWebsite => 'Zadejte platný web';

  @override
  String get contactUpdated => 'Kontakt aktualizován';

  @override
  String get contactSaved => 'Kontakt uložen';

  @override
  String get failedToSaveContact => 'Kontakt se nepodařilo uložit';

  @override
  String get deleteContact => 'Smazat kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Opravdu chcete smazat kontakt $name?';
  }

  @override
  String get searchTags => 'Hledat štítky...';

  @override
  String get createTag => 'Vytvořit štítek';

  @override
  String get editTag => 'Upravit štítek';

  @override
  String get tagName => 'Název štítku';

  @override
  String get enterTagName => 'Zadejte název štítku';

  @override
  String get tagNameRequired => 'Název štítku je povinný';

  @override
  String get tagNameTooLong => 'Název štítku může mít maximálně 50 znaků';

  @override
  String get color => 'Barva';

  @override
  String get tagPreview => 'Náhled štítku';

  @override
  String get update => 'Aktualizovat';

  @override
  String tagCreated(Object name) {
    return 'Štítek \"$name\" vytvořen';
  }

  @override
  String tagUpdated(Object name) {
    return 'Štítek \"$name\" aktualizován';
  }

  @override
  String tagDeleted(Object name) {
    return 'Štítek \"$name\" smazán';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Štítek se nepodařilo vytvořit: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Štítek se nepodařilo aktualizovat: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Štítek se nepodařilo smazat: $error';
  }

  @override
  String get deleteTag => 'Smazat štítek';

  @override
  String confirmDeleteTag(Object name) {
    return 'Opravdu chcete smazat \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktů',
      few: '$count kontakty',
      one: '1 kontakt',
    );
    return 'Tento štítek používá $_temp0. Bude odebrán ze všech kontaktů.';
  }

  @override
  String get noTagsYet => 'Zatím žádné štítky';

  @override
  String get noTagsFound => 'Nebyly nalezeny žádné štítky';

  @override
  String get createFirstTag => 'Vytvořte první štítek pro organizaci kontaktů';

  @override
  String get tryDifferentSearch => 'Zkuste jiný hledaný výraz';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktů',
      few: '$count kontakty',
      one: '1 kontakt',
      zero: '0 kontaktů',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Hledat nebo vytvořit štítky';

  @override
  String get selectedTags => 'Vybrané štítky';

  @override
  String get availableTags => 'Dostupné štítky';

  @override
  String createTagNamed(Object name) {
    return 'Vytvořit \"$name\"';
  }

  @override
  String get categoryPersonal => 'Osobní';

  @override
  String get categoryWork => 'Práce';

  @override
  String get categoryFamily => 'Rodina';

  @override
  String get categoryFriends => 'Přátelé';

  @override
  String get categoryBusiness => 'Obchodní';

  @override
  String get xlsxExportStylePremium => 'Styl exportu XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standardní světlý';

  @override
  String get xlsxStyleDarkMode => 'Tmavý režim';

  @override
  String get xlsxStyleCorporateBlue => 'Firemní modrá';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdově zelená';

  @override
  String get xlsxStyleMidnightPurple => 'Půlnoční fialová';

  @override
  String get xlsxStyleOceanTeal => 'Oceánová tyrkysová';

  @override
  String get xlsxStyleRoseGold => 'Růžové zlato';

  @override
  String get exportContactsDialog =>
      'NetBase uloží soubor Excel (.xlsx) do:\n\nAndroid: Downloads/NetBase\niPhone: Soubory > Na mém iPhonu > NetBase > NetBase\n\nSoubor obsahuje listy Contacts a Tags.';

  @override
  String get importContactsDialog =>
      'Importujte nejnovější soubor Excel (.xlsx) z místní složky NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Soubory > Na mém iPhonu > NetBase > NetBase\n\nMůžete také ručně vybrat konkrétní soubor XLSX.';

  @override
  String get exportingContacts => 'Export kontaktů...';

  @override
  String get importingContacts => 'Import kontaktů...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakty exportovány do $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Export selhal: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import selhal: $error';
  }

  @override
  String get importResults => 'Výsledky importu';

  @override
  String totalContactsProcessed(int count) {
    return 'Zpracované kontakty: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Úspěšně importováno: $count';
  }

  @override
  String errors(int count) {
    return 'Chyby: $count';
  }

  @override
  String get errorDetails => 'Podrobnosti chyby:';

  @override
  String andMoreErrors(int count) {
    return '... a dalších $count chyb';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import dokončen: $success/$total kontaktů importováno';
  }
}
