// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Kezdőlap';

  @override
  String get addContact => 'Kapcsolat hozzáadása';

  @override
  String get editContact => 'Kapcsolat szerkesztése';

  @override
  String get tags => 'Címkék';

  @override
  String get settings => 'Beállítások';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get language => 'Nyelv';

  @override
  String get systemDefault => 'Rendszer alapértelmezése';

  @override
  String get followsDeviceLanguage => 'Az eszköz nyelvét használja';

  @override
  String get darkMode => 'Sötét mód';

  @override
  String get enabled => 'Bekapcsolva';

  @override
  String get disabled => 'Kikapcsolva';

  @override
  String get xlsxExportStyle => 'XLSX exportálási stílus';

  @override
  String get premiumAppearance => 'Prémium megjelenés';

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
  String get connectGoogleDrive => 'Google Drive csatlakoztatása';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Biztonsági mentés létrehozása és automatikus mentés bekapcsolása';

  @override
  String get googleDriveError => 'Google Drive-hiba';

  @override
  String get googleDriveConnected => 'Google Drive csatlakoztatva';

  @override
  String get connectedAccount => 'Csatlakoztatott fiók';

  @override
  String get autoBackup => 'Automatikus mentés';

  @override
  String get backupNow => 'Mentés most';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Jelenlegi XLSX mentése a Google Drive-ra';

  @override
  String get restoreFromGoogleDrive => 'Visszaállítás Google Drive-ból';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Legújabb XLSX importálása Google Drive-ból';

  @override
  String get disconnectGoogleDrive => 'Google Drive leválasztása';

  @override
  String get turnsOffAutoBackup =>
      'Kikapcsolja az automatikus mentést ezen az eszközön';

  @override
  String get lastDriveWarning => 'Utolsó Drive-figyelmeztetés';

  @override
  String get dataManagement => 'Adatkezelés';

  @override
  String get exportContacts => 'Kapcsolatok exportálása';

  @override
  String get importContacts => 'Kapcsolatok importálása';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'XLSX mentése a helyi NetBase mappába';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Legújabb XLSX importálása a NetBase mappából';

  @override
  String get statistics => 'Statisztikák';

  @override
  String get totalContacts => 'Kapcsolatok összesen';

  @override
  String get favoriteContacts => 'Kedvenc kapcsolatok';

  @override
  String get totalTags => 'Címkék összesen';

  @override
  String get about => 'Névjegy';

  @override
  String get appVersion => 'Alkalmazásverzió';

  @override
  String get privacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Súgó és támogatás';

  @override
  String get privacyPolicyBody =>
      'A NetBase adatvédelmi irányelvei\n\n1. Adatgyűjtés\nA NetBase a kapcsolati adatokat helyileg, az eszközön tárolja. Nem gyűjtjük és nem továbbítjuk személyes adatait külső szerverekre.\n\n2. Adattárolás\nMinden kapcsolati adat helyileg, SQLite-adatbázisban kerül tárolásra. Az opcionális Google Drive biztonsági mentéshez kifejezett hozzájárulás szükséges.\n\n3. Engedélyek\nAz alkalmazás engedélyt kérhet a kapcsolatokhoz, tárhelyhez és kamerához, hogy minden funkciót biztosítani tudjon.\n\n4. Harmadik féltől származó szolgáltatások\nA Google Drive-integráció opcionális, és a Google adatvédelmi irányelvei vonatkoznak rá.';

  @override
  String get helpAndSupportBody =>
      'NetBase súgó\n\nElső lépések:\n• Koppintson a + gombra az első kapcsolat hozzáadásához\n• Használjon címkéket a kapcsolatok érdeklődési kör vagy csoport szerinti rendszerezéséhez\n• Húzza balra a kapcsolatot, hogy kedvencként jelölje meg\n• Húzza jobbra a kapcsolatot a törléshez\n\nFunkciók:\n• Kapcsolatok keresése név, e-mail vagy telefonszám alapján\n• Szűrés kategóriák és címkék szerint\n• Sötét és világos téma támogatása\n• Helyi adattárolás a nagyobb adatvédelemért\n\nTovábbi segítségre van szüksége?\nÍrjon nekünk: pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Mégse';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Törlés';

  @override
  String get close => 'Bezárás';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get share => 'Megosztás';

  @override
  String get save => 'Mentés';

  @override
  String get retry => 'Újra';

  @override
  String get undo => 'Visszavonás';

  @override
  String get favorite => 'Kedvenc';

  @override
  String get unfavorite => 'Eltávolítás a kedvencekből';

  @override
  String get chooseFile => 'Fájl kiválasztása';

  @override
  String get importLatest => 'Legújabb importálása';

  @override
  String get export => 'Exportálás';

  @override
  String get import => 'Importálás';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapcsolat',
      one: '1 kapcsolat',
      zero: '0 kapcsolat',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Kapcsolatok keresése...';

  @override
  String get clearSearch => 'Keresés törlése';

  @override
  String get showAllContacts => 'Összes kapcsolat megjelenítése';

  @override
  String get showFavoritesOnly => 'Csak kedvencek megjelenítése';

  @override
  String get errorLoadingContacts => 'Hiba a kapcsolatok betöltésekor';

  @override
  String get noContactsFound => 'Nem található kapcsolat';

  @override
  String get noContactsYet => 'Még nincsenek kapcsolatok';

  @override
  String get tryAdjustingFilters => 'Próbálja módosítani a szűrőket';

  @override
  String get addFirstContactToStart =>
      'Adja hozzá az első kapcsolatot a kezdéshez';

  @override
  String contactDeleted(Object name) {
    return '$name törölve';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name frissítve',
        'false': '$name sikeresen hozzáadva',
        'other': '$name mentve',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'A kapcsolat frissítése sikertelen: $error',
        'false': 'A kapcsolat hozzáadása sikertelen: $error',
        'other': 'A kapcsolat mentése sikertelen: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Alapadatok';

  @override
  String get contactInformation => 'Kapcsolati adatok';

  @override
  String get socialMedia => 'Közösségi média';

  @override
  String get noSocialLinksAdded => 'Nincs hozzáadott közösségi link';

  @override
  String get addSocialLink => 'Közösségi link hozzáadása';

  @override
  String get editSocialLink => 'Közösségi link szerkesztése';

  @override
  String get platform => 'Platform';

  @override
  String get customPlatformName => 'Egyéni platformnév';

  @override
  String get profileUrl => 'Profil URL-címe';

  @override
  String get urlCannotBeEmpty => 'Az URL nem lehet üres';

  @override
  String get other => 'Egyéb';

  @override
  String get workInformation => 'Munkahelyi adatok';

  @override
  String get organization => 'Szervezet';

  @override
  String get additionalInformation => 'További információk';

  @override
  String get addToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get removeFromFavorites => 'Eltávolítás a kedvencekből';

  @override
  String get addedToFavorites => 'Hozzáadva a kedvencekhez';

  @override
  String get removedFromFavorites => 'Eltávolítva a kedvencekből';

  @override
  String get copiedToClipboard => 'Vágólapra másolva';

  @override
  String get contactCopiedToClipboard => 'Kapcsolat vágólapra másolva';

  @override
  String get firstName => 'Keresztnév';

  @override
  String get lastName => 'Vezetéknév';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-mail';

  @override
  String get address => 'Cím';

  @override
  String get website => 'Webhely';

  @override
  String get company => 'Cég';

  @override
  String get jobTitle => 'Pozíció';

  @override
  String get category => 'Kategória';

  @override
  String get categories => 'Kategóriák';

  @override
  String get notes => 'Jegyzetek';

  @override
  String get saveContact => 'Kapcsolat mentése';

  @override
  String get saveChanges => 'Módosítások mentése';

  @override
  String get savingContact => 'Kapcsolat mentése...';

  @override
  String get savingChanges => 'Módosítások mentése...';

  @override
  String get firstNameRequired => 'A keresztnév kötelező';

  @override
  String get invalidEmail => 'Adjon meg érvényes e-mail-címet';

  @override
  String get invalidWebsite => 'Adjon meg érvényes webhelyet';

  @override
  String get contactUpdated => 'Kapcsolat frissítve';

  @override
  String get contactSaved => 'Kapcsolat mentve';

  @override
  String get failedToSaveContact => 'A kapcsolat mentése sikertelen';

  @override
  String get deleteContact => 'Kapcsolat törlése';

  @override
  String confirmDeleteContact(Object name) {
    return 'Biztosan törli ezt a kapcsolatot: $name?';
  }

  @override
  String get searchTags => 'Címkék keresése...';

  @override
  String get createTag => 'Címke létrehozása';

  @override
  String get editTag => 'Címke szerkesztése';

  @override
  String get tagName => 'Címke neve';

  @override
  String get enterTagName => 'Adja meg a címke nevét';

  @override
  String get tagNameRequired => 'A címke neve kötelező';

  @override
  String get tagNameTooLong => 'A címke neve legfeljebb 50 karakter lehet';

  @override
  String get color => 'Szín';

  @override
  String get tagPreview => 'Címke előnézete';

  @override
  String get update => 'Frissítés';

  @override
  String tagCreated(Object name) {
    return '\"$name\" címke létrehozva';
  }

  @override
  String tagUpdated(Object name) {
    return '\"$name\" címke frissítve';
  }

  @override
  String tagDeleted(Object name) {
    return '\"$name\" címke törölve';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'A címke létrehozása sikertelen: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'A címke frissítése sikertelen: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'A címke törlése sikertelen: $error';
  }

  @override
  String get deleteTag => 'Címke törlése';

  @override
  String confirmDeleteTag(Object name) {
    return 'Biztosan törli ezt: \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapcsolat',
      one: '1 kapcsolat',
    );
    return 'Ezt a címkét $_temp0 használja. Minden kapcsolatból eltávolításra kerül.';
  }

  @override
  String get noTagsYet => 'Még nincsenek címkék';

  @override
  String get noTagsFound => 'Nem található címke';

  @override
  String get createFirstTag =>
      'Hozza létre az első címkét a kapcsolatok rendszerezéséhez';

  @override
  String get tryDifferentSearch => 'Próbáljon más keresési kifejezést';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapcsolat',
      one: '1 kapcsolat',
      zero: '0 kapcsolat',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Címkék keresése vagy létrehozása';

  @override
  String get selectedTags => 'Kiválasztott címkék';

  @override
  String get availableTags => 'Elérhető címkék';

  @override
  String createTagNamed(Object name) {
    return '\"$name\" létrehozása';
  }

  @override
  String get categoryPersonal => 'Személyes';

  @override
  String get categoryWork => 'Munka';

  @override
  String get categoryFamily => 'Család';

  @override
  String get categoryFriends => 'Barátok';

  @override
  String get categoryBusiness => 'Üzleti';

  @override
  String get xlsxExportStylePremium => 'XLSX exportálási stílus (premium)';

  @override
  String get xlsxStyleStandardLight => 'Alap világos';

  @override
  String get xlsxStyleDarkMode => 'Sötét mód';

  @override
  String get xlsxStyleCorporateBlue => 'Vállalati kék';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdzöld';

  @override
  String get xlsxStyleMidnightPurple => 'Éjféli lila';

  @override
  String get xlsxStyleOceanTeal => 'Óceáni türkiz';

  @override
  String get xlsxStyleRoseGold => 'Rózsaarany';

  @override
  String get exportContactsDialog =>
      'A NetBase Excel-fájlt (.xlsx) ment ide:\n\nAndroid: Downloads/NetBase\niPhone: Fájlok > Az iPhone-omon > NetBase > NetBase\n\nA fájl a Contacts és Tags munkalapokat tartalmazza.';

  @override
  String get importContactsDialog =>
      'Importálja a legújabb Excel-fájlt (.xlsx) a helyi NetBase mappából.\n\nAndroid: Downloads/NetBase\niPhone: Fájlok > Az iPhone-omon > NetBase > NetBase\n\nKézzel is kiválaszthat egy konkrét XLSX-fájlt.';

  @override
  String get exportingContacts => 'Kapcsolatok exportálása...';

  @override
  String get importingContacts => 'Kapcsolatok importálása...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kapcsolatok exportálva ide: $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Exportálás sikertelen: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Importálás sikertelen: $error';
  }

  @override
  String get importResults => 'Importálás eredménye';

  @override
  String totalContactsProcessed(int count) {
    return 'Feldolgozott kapcsolatok: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Sikeresen importálva: $count';
  }

  @override
  String errors(int count) {
    return 'Hibák: $count';
  }

  @override
  String get errorDetails => 'Hiba részletei:';

  @override
  String andMoreErrors(int count) {
    return '... és további $count hiba';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importálás befejezve: $success/$total kapcsolat importálva';
  }
}
