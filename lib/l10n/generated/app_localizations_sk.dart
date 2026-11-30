// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Domov';

  @override
  String get addContact => 'Pridať kontakt';

  @override
  String get editContact => 'Upraviť kontakt';

  @override
  String get tags => 'Štítky';

  @override
  String get settings => 'Nastavenia';

  @override
  String get appearance => 'Vzhľad';

  @override
  String get language => 'Jazyk';

  @override
  String get systemDefault => 'Podľa systému';

  @override
  String get followsDeviceLanguage => 'Používa jazyk zariadenia';

  @override
  String get darkMode => 'Tmavý režim';

  @override
  String get enabled => 'Zapnuté';

  @override
  String get disabled => 'Vypnuté';

  @override
  String get xlsxExportStyle => 'Štýl exportu XLSX';

  @override
  String get premiumAppearance => 'Prémiový vzhľad';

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
  String get connectGoogleDrive => 'Pripojiť Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Vytvoriť zálohu a zapnúť automatické zálohovanie';

  @override
  String get googleDriveError => 'Chyba Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive pripojený';

  @override
  String get connectedAccount => 'Pripojený účet';

  @override
  String get autoBackup => 'Automatické zálohovanie';

  @override
  String get backupNow => 'Zálohovať teraz';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Uložiť aktuálny XLSX na Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Obnoviť z Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importovať najnovší XLSX z Google Drive';

  @override
  String get disconnectGoogleDrive => 'Odpojiť Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Vypne automatické zálohovanie na tomto zariadení';

  @override
  String get lastDriveWarning => 'Posledné upozornenie Drive';

  @override
  String get dataManagement => 'Správa údajov';

  @override
  String get exportContacts => 'Exportovať kontakty';

  @override
  String get importContacts => 'Importovať kontakty';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Uložiť XLSX do lokálneho priečinka NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importovať najnovší XLSX z priečinka NetBase';

  @override
  String get statistics => 'Štatistiky';

  @override
  String get totalContacts => 'Celkový počet kontaktov';

  @override
  String get favoriteContacts => 'Obľúbené kontakty';

  @override
  String get totalTags => 'Celkový počet štítkov';

  @override
  String get about => 'O aplikácii';

  @override
  String get appVersion => 'Verzia aplikácie';

  @override
  String get privacyPolicy => 'Zásady ochrany súkromia';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Pomoc a podpora';

  @override
  String get privacyPolicyBody =>
      'Zásady ochrany súkromia NetBase\n\n1. Zhromažďovanie údajov\nNetBase ukladá informácie o vašich kontaktoch lokálne vo vašom zariadení. Vaše osobné údaje nezhromažďujeme ani neposielame na externé servery.\n\n2. Ukladanie údajov\nVšetky kontaktné údaje sú uložené lokálne v databáze SQLite. Voliteľná záloha na Google Drive vyžaduje váš výslovný súhlas.\n\n3. Povolenia\nAplikácia môže požiadať o povolenia ku kontaktom, úložisku a fotoaparátu, aby mohla poskytovať všetky funkcie.\n\n4. Služby tretích strán\nIntegrácia s Google Drive je voliteľná a riadi sa zásadami ochrany súkromia spoločnosti Google.';

  @override
  String get helpAndSupportBody =>
      'Pomoc NetBase\n\nZačíname:\n• Ťuknite na tlačidlo + a pridajte prvý kontakt\n• Používajte štítky na organizovanie kontaktov podľa záujmov alebo skupín\n• Potiahnutím kontaktu doľava ho označíte ako obľúbený\n• Potiahnutím kontaktu doprava ho odstránite\n\nFunkcie:\n• Vyhľadávanie kontaktov podľa mena, e-mailu alebo telefónu\n• Filtrovanie podľa kategórií a štítkov\n• Podpora tmavého a svetlého motívu\n• Lokálne ukladanie údajov pre väčšie súkromie\n\nPotrebujete ďalšiu pomoc?\nNapíšte nám na pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Odstrániť';

  @override
  String get close => 'Zavrieť';

  @override
  String get edit => 'Upraviť';

  @override
  String get share => 'Zdieľať';

  @override
  String get save => 'Uložiť';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get undo => 'Späť';

  @override
  String get favorite => 'Obľúbené';

  @override
  String get unfavorite => 'Odstrániť z obľúbených';

  @override
  String get chooseFile => 'Vybrať súbor';

  @override
  String get importLatest => 'Importovať najnovšie';

  @override
  String get export => 'Exportovať';

  @override
  String get import => 'Importovať';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktov',
      few: '$count kontakty',
      one: '1 kontakt',
      zero: '0 kontaktov',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Hľadať kontakty...';

  @override
  String get clearSearch => 'Vymazať vyhľadávanie';

  @override
  String get showAllContacts => 'Zobraziť všetky kontakty';

  @override
  String get showFavoritesOnly => 'Zobraziť iba obľúbené';

  @override
  String get errorLoadingContacts => 'Chyba pri načítaní kontaktov';

  @override
  String get noContactsFound => 'Nenašli sa žiadne kontakty';

  @override
  String get noContactsYet => 'Zatiaľ žiadne kontakty';

  @override
  String get tryAdjustingFilters => 'Skúste upraviť filtre';

  @override
  String get addFirstContactToStart => 'Začnite pridaním prvého kontaktu';

  @override
  String contactDeleted(Object name) {
    return '$name odstránený';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name aktualizovaný',
        'false': '$name úspešne pridaný',
        'other': '$name uložený',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kontakt sa nepodarilo aktualizovať: $error',
        'false': 'Kontakt sa nepodarilo pridať: $error',
        'other': 'Kontakt sa nepodarilo uložiť: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Základné informácie';

  @override
  String get contactInformation => 'Kontaktné údaje';

  @override
  String get socialMedia => 'Sociálne siete';

  @override
  String get noSocialLinksAdded =>
      'Nie sú pridané žiadne odkazy na sociálne siete';

  @override
  String get addSocialLink => 'Pridať odkaz na sociálnu sieť';

  @override
  String get editSocialLink => 'Upraviť odkaz na sociálnu sieť';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Vlastný názov platformy';

  @override
  String get profileUrl => 'URL profilu';

  @override
  String get urlCannotBeEmpty => 'URL nesmie byť prázdne';

  @override
  String get other => 'Iné';

  @override
  String get workInformation => 'Pracovné informácie';

  @override
  String get organization => 'Organizácia';

  @override
  String get additionalInformation => 'Ďalšie informácie';

  @override
  String get addToFavorites => 'Pridať medzi obľúbené';

  @override
  String get removeFromFavorites => 'Odstrániť z obľúbených';

  @override
  String get addedToFavorites => 'Pridané medzi obľúbené';

  @override
  String get removedFromFavorites => 'Odstránené z obľúbených';

  @override
  String get copiedToClipboard => 'Skopírované do schránky';

  @override
  String get contactCopiedToClipboard => 'Kontakt skopírovaný do schránky';

  @override
  String get firstName => 'Meno';

  @override
  String get lastName => 'Priezvisko';

  @override
  String get phone => 'Telefón';

  @override
  String get email => 'E-mail';

  @override
  String get address => 'Adresa';

  @override
  String get website => 'Web';

  @override
  String get company => 'Firma';

  @override
  String get jobTitle => 'Pozícia';

  @override
  String get category => 'Kategória';

  @override
  String get categories => 'Kategórie';

  @override
  String get notes => 'Poznámky';

  @override
  String get saveContact => 'Uložiť kontakt';

  @override
  String get saveChanges => 'Uložiť zmeny';

  @override
  String get savingContact => 'Ukladanie kontaktu...';

  @override
  String get savingChanges => 'Ukladanie zmien...';

  @override
  String get firstNameRequired => 'Meno je povinné';

  @override
  String get invalidEmail => 'Zadajte platný e-mail';

  @override
  String get invalidWebsite => 'Zadajte platný web';

  @override
  String get contactUpdated => 'Kontakt aktualizovaný';

  @override
  String get contactSaved => 'Kontakt uložený';

  @override
  String get failedToSaveContact => 'Kontakt sa nepodarilo uložiť';

  @override
  String get deleteContact => 'Odstrániť kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Naozaj chcete odstrániť kontakt $name?';
  }

  @override
  String get searchTags => 'Hľadať štítky...';

  @override
  String get createTag => 'Vytvoriť štítok';

  @override
  String get editTag => 'Upraviť štítok';

  @override
  String get tagName => 'Názov štítka';

  @override
  String get enterTagName => 'Zadajte názov štítka';

  @override
  String get tagNameRequired => 'Názov štítka je povinný';

  @override
  String get tagNameTooLong => 'Názov štítka môže mať najviac 50 znakov';

  @override
  String get color => 'Farba';

  @override
  String get tagPreview => 'Náhľad štítka';

  @override
  String get update => 'Aktualizovať';

  @override
  String tagCreated(Object name) {
    return 'Štítok \"$name\" vytvorený';
  }

  @override
  String tagUpdated(Object name) {
    return 'Štítok \"$name\" aktualizovaný';
  }

  @override
  String tagDeleted(Object name) {
    return 'Štítok \"$name\" odstránený';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Štítok sa nepodarilo vytvoriť: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Štítok sa nepodarilo aktualizovať: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Štítok sa nepodarilo odstrániť: $error';
  }

  @override
  String get deleteTag => 'Odstrániť štítok';

  @override
  String confirmDeleteTag(Object name) {
    return 'Naozaj chcete odstrániť \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktov',
      few: '$count kontakty',
      one: '1 kontakt',
    );
    return 'Tento štítok používa $_temp0. Bude odstránený zo všetkých kontaktov.';
  }

  @override
  String get noTagsYet => 'Zatiaľ žiadne štítky';

  @override
  String get noTagsFound => 'Nenašli sa žiadne štítky';

  @override
  String get createFirstTag =>
      'Vytvorte prvý štítok na organizovanie kontaktov';

  @override
  String get tryDifferentSearch => 'Skúste iný hľadaný výraz';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktov',
      few: '$count kontakty',
      one: '1 kontakt',
      zero: '0 kontaktov',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Hľadať alebo vytvoriť štítky';

  @override
  String get selectedTags => 'Vybrané štítky';

  @override
  String get availableTags => 'Dostupné štítky';

  @override
  String createTagNamed(Object name) {
    return 'Vytvoriť \"$name\"';
  }

  @override
  String get categoryPersonal => 'Osobné';

  @override
  String get categoryWork => 'Práca';

  @override
  String get categoryFamily => 'Rodina';

  @override
  String get categoryFriends => 'Priatelia';

  @override
  String get categoryBusiness => 'Obchodné';

  @override
  String get xlsxExportStylePremium => 'Štýl exportu XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Štandardný svetlý';

  @override
  String get xlsxStyleDarkMode => 'Tmavý režim';

  @override
  String get xlsxStyleCorporateBlue => 'Firemná modrá';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdovo zelená';

  @override
  String get xlsxStyleMidnightPurple => 'Polnočná fialová';

  @override
  String get xlsxStyleOceanTeal => 'Oceánová tyrkysová';

  @override
  String get xlsxStyleRoseGold => 'Ružové zlato';

  @override
  String get exportContactsDialog =>
      'NetBase uloží súbor Excel (.xlsx) do:\n\nAndroid: Downloads/NetBase\niPhone: Súbory > Na mojom iPhone > NetBase > NetBase\n\nSúbor obsahuje hárky Contacts a Tags.';

  @override
  String get importContactsDialog =>
      'Importujte najnovší súbor Excel (.xlsx) z lokálneho priečinka NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Súbory > Na mojom iPhone > NetBase > NetBase\n\nMôžete tiež ručne vybrať konkrétny súbor XLSX.';

  @override
  String get exportingContacts => 'Export kontaktov...';

  @override
  String get importingContacts => 'Import kontaktov...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakty exportované do $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Export zlyhal: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import zlyhal: $error';
  }

  @override
  String get importResults => 'Výsledky importu';

  @override
  String totalContactsProcessed(int count) {
    return 'Spracované kontakty: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Úspešne importované: $count';
  }

  @override
  String errors(int count) {
    return 'Chyby: $count';
  }

  @override
  String get errorDetails => 'Podrobnosti chyby:';

  @override
  String andMoreErrors(int count) {
    return '... a ďalších $count chýb';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import dokončený: $success/$total kontaktov importovaných';
  }
}
