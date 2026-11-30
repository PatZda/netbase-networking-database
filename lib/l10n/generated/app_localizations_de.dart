// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Home';

  @override
  String get addContact => 'Kontakt hinzufügen';

  @override
  String get editContact => 'Kontakt bearbeiten';

  @override
  String get tags => 'Tags';

  @override
  String get settings => 'Einstellungen';

  @override
  String get appearance => 'Darstellung';

  @override
  String get language => 'Sprache';

  @override
  String get systemDefault => 'Systemeinstellung';

  @override
  String get followsDeviceLanguage => 'Verwendet die Gerätesprache';

  @override
  String get darkMode => 'Dunkler Modus';

  @override
  String get enabled => 'Aktiviert';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get xlsxExportStyle => 'XLSX-Exportstil';

  @override
  String get premiumAppearance => 'Premium-Darstellung';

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
  String get connectGoogleDrive => 'Google Drive verbinden';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Sicherungsdatei erstellen und Auto Backup aktivieren';

  @override
  String get googleDriveError => 'Google-Drive-Fehler';

  @override
  String get googleDriveConnected => 'Google Drive verbunden';

  @override
  String get connectedAccount => 'Verbundenes Konto';

  @override
  String get autoBackup => 'Auto Backup';

  @override
  String get backupNow => 'Jetzt sichern';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Aktuelle XLSX in Google Drive speichern';

  @override
  String get restoreFromGoogleDrive => 'Aus Google Drive wiederherstellen';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Neueste XLSX aus Google Drive importieren';

  @override
  String get disconnectGoogleDrive => 'Google Drive trennen';

  @override
  String get turnsOffAutoBackup => 'Deaktiviert Auto Backup auf diesem Gerät';

  @override
  String get lastDriveWarning => 'Letzte Drive-Warnung';

  @override
  String get dataManagement => 'Datenverwaltung';

  @override
  String get exportContacts => 'Kontakte exportieren';

  @override
  String get importContacts => 'Kontakte importieren';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'XLSX im lokalen NetBase-Ordner speichern';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Neueste XLSX aus dem NetBase-Ordner importieren';

  @override
  String get statistics => 'Statistiken';

  @override
  String get totalContacts => 'Kontakte insgesamt';

  @override
  String get favoriteContacts => 'Favorisierte Kontakte';

  @override
  String get totalTags => 'Tags insgesamt';

  @override
  String get about => 'Über die App';

  @override
  String get appVersion => 'App-Version';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Hilfe & Support';

  @override
  String get privacyPolicyBody =>
      'NetBase-Datenschutzrichtlinie\n\n1. Datenerhebung\nNetBase speichert deine Kontaktinformationen lokal auf deinem Gerät. Wir erfassen oder übertragen deine personenbezogenen Daten nicht an externe Server.\n\n2. Datenspeicherung\nAlle Kontaktdaten werden lokal in einer SQLite-Datenbank gespeichert. Die optionale Sicherung in Google Drive erfordert deine ausdrückliche Zustimmung.\n\n3. Berechtigungen\nDie App kann Berechtigungen für Kontakte, Speicher und Kamera anfordern, um den vollen Funktionsumfang bereitzustellen.\n\n4. Dienste von Drittanbietern\nDie Google-Drive-Integration ist optional und unterliegt der Datenschutzrichtlinie von Google.';

  @override
  String get helpAndSupportBody =>
      'NetBase-Hilfe\n\nErste Schritte:\n• Tippe auf die +-Schaltfläche, um deinen ersten Kontakt hinzuzufügen\n• Verwende Tags, um Kontakte nach Interessen oder Gruppen zu organisieren\n• Wische Kontakte nach links, um sie als Favorit zu markieren\n• Wische Kontakte nach rechts, um sie zu löschen\n\nFunktionen:\n• Kontakte nach Name, E-Mail oder Telefon suchen\n• Nach Kategorien und Tags filtern\n• Unterstützung für dunkles und helles Design\n• Lokale Datenspeicherung für mehr Privatsphäre\n\nBrauchst du weitere Hilfe?\nSchreib uns an pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Löschen';

  @override
  String get close => 'Schließen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get share => 'Teilen';

  @override
  String get save => 'Speichern';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get favorite => 'Favorit';

  @override
  String get unfavorite => 'Aus Favoriten entfernen';

  @override
  String get chooseFile => 'Datei auswählen';

  @override
  String get importLatest => 'Neueste importieren';

  @override
  String get export => 'Exportieren';

  @override
  String get import => 'Importieren';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakte',
      one: '1 Kontakt',
      zero: '0 Kontakte',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Kontakte suchen...';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get showAllContacts => 'Alle Kontakte anzeigen';

  @override
  String get showFavoritesOnly => 'Nur Favoriten anzeigen';

  @override
  String get errorLoadingContacts => 'Fehler beim Laden der Kontakte';

  @override
  String get noContactsFound => 'Keine Kontakte gefunden';

  @override
  String get noContactsYet => 'Noch keine Kontakte';

  @override
  String get tryAdjustingFilters => 'Versuche, die Filter anzupassen';

  @override
  String get addFirstContactToStart =>
      'Füge deinen ersten Kontakt hinzu, um zu beginnen';

  @override
  String contactDeleted(Object name) {
    return '$name gelöscht';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name aktualisiert',
        'false': '$name erfolgreich hinzugefügt',
        'other': '$name gespeichert',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kontakt konnte nicht aktualisiert werden: $error',
        'false': 'Kontakt konnte nicht hinzugefügt werden: $error',
        'other': 'Kontakt konnte nicht gespeichert werden: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Grundinformationen';

  @override
  String get contactInformation => 'Kontaktinformationen';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get noSocialLinksAdded => 'Keine Social-Media-Links hinzugefügt';

  @override
  String get addSocialLink => 'Social-Media-Link hinzufügen';

  @override
  String get editSocialLink => 'Social-Media-Link bearbeiten';

  @override
  String get platform => 'Plattform';

  @override
  String get customPlatformName => 'Eigener Plattformname';

  @override
  String get profileUrl => 'Profil-URL';

  @override
  String get urlCannotBeEmpty => 'URL darf nicht leer sein';

  @override
  String get other => 'Andere';

  @override
  String get workInformation => 'Arbeitsinformationen';

  @override
  String get organization => 'Organisation';

  @override
  String get additionalInformation => 'Zusätzliche Informationen';

  @override
  String get addToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get removeFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get addedToFavorites => 'Zu Favoriten hinzugefügt';

  @override
  String get removedFromFavorites => 'Aus Favoriten entfernt';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get contactCopiedToClipboard =>
      'Kontakt in die Zwischenablage kopiert';

  @override
  String get firstName => 'Vorname';

  @override
  String get lastName => 'Nachname';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-Mail';

  @override
  String get address => 'Adresse';

  @override
  String get website => 'Website';

  @override
  String get company => 'Firma';

  @override
  String get jobTitle => 'Position';

  @override
  String get category => 'Kategorie';

  @override
  String get categories => 'Kategorien';

  @override
  String get notes => 'Notizen';

  @override
  String get saveContact => 'Kontakt speichern';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get savingContact => 'Kontakt wird gespeichert...';

  @override
  String get savingChanges => 'Änderungen werden gespeichert...';

  @override
  String get firstNameRequired => 'Vorname ist erforderlich';

  @override
  String get invalidEmail => 'Bitte gib eine gültige E-Mail-Adresse ein';

  @override
  String get invalidWebsite => 'Bitte gib eine gültige Website ein';

  @override
  String get contactUpdated => 'Kontakt aktualisiert';

  @override
  String get contactSaved => 'Kontakt gespeichert';

  @override
  String get failedToSaveContact => 'Kontakt konnte nicht gespeichert werden';

  @override
  String get deleteContact => 'Kontakt löschen';

  @override
  String confirmDeleteContact(Object name) {
    return 'Möchtest du $name wirklich löschen?';
  }

  @override
  String get searchTags => 'Tags suchen...';

  @override
  String get createTag => 'Tag erstellen';

  @override
  String get editTag => 'Tag bearbeiten';

  @override
  String get tagName => 'Tag-Name';

  @override
  String get enterTagName => 'Tag-Namen eingeben';

  @override
  String get tagNameRequired => 'Tag-Name ist erforderlich';

  @override
  String get tagNameTooLong => 'Tag-Name darf höchstens 50 Zeichen lang sein';

  @override
  String get color => 'Farbe';

  @override
  String get tagPreview => 'Tag-Vorschau';

  @override
  String get update => 'Aktualisieren';

  @override
  String tagCreated(Object name) {
    return 'Tag \"$name\" erstellt';
  }

  @override
  String tagUpdated(Object name) {
    return 'Tag \"$name\" aktualisiert';
  }

  @override
  String tagDeleted(Object name) {
    return 'Tag \"$name\" gelöscht';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Tag konnte nicht erstellt werden: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Tag konnte nicht aktualisiert werden: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Tag konnte nicht gelöscht werden: $error';
  }

  @override
  String get deleteTag => 'Tag löschen';

  @override
  String confirmDeleteTag(Object name) {
    return 'Möchtest du \"$name\" wirklich löschen?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakten',
      one: '1 Kontakt',
    );
    return 'Dieser Tag wird von $_temp0 verwendet. Er wird aus allen Kontakten entfernt.';
  }

  @override
  String get noTagsYet => 'Noch keine Tags';

  @override
  String get noTagsFound => 'Keine Tags gefunden';

  @override
  String get createFirstTag =>
      'Erstelle deinen ersten Tag, um Kontakte zu organisieren';

  @override
  String get tryDifferentSearch => 'Versuche einen anderen Suchbegriff';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakte',
      one: '1 Kontakt',
      zero: '0 Kontakte',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Tags suchen oder erstellen';

  @override
  String get selectedTags => 'Ausgewählte Tags';

  @override
  String get availableTags => 'Verfügbare Tags';

  @override
  String createTagNamed(Object name) {
    return '\"$name\" erstellen';
  }

  @override
  String get categoryPersonal => 'Privat';

  @override
  String get categoryWork => 'Arbeit';

  @override
  String get categoryFamily => 'Familie';

  @override
  String get categoryFriends => 'Freunde';

  @override
  String get categoryBusiness => 'Geschäftlich';

  @override
  String get xlsxExportStylePremium => 'XLSX-Exportstil (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Standard hell';

  @override
  String get xlsxStyleDarkMode => 'Dunkler Modus';

  @override
  String get xlsxStyleCorporateBlue => 'Business-Blau';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdgrün';

  @override
  String get xlsxStyleMidnightPurple => 'Mitternachtsviolett';

  @override
  String get xlsxStyleOceanTeal => 'Ozean-Teal';

  @override
  String get xlsxStyleRoseGold => 'Roségold';

  @override
  String get exportContactsDialog =>
      'NetBase speichert eine Excel-Datei (.xlsx) unter:\n\nAndroid: Downloads/NetBase\niPhone: Dateien > Auf meinem iPhone > NetBase > NetBase\n\nDie Datei enthält die Tabellen Contacts und Tags.';

  @override
  String get importContactsDialog =>
      'Importiere die neueste Excel-Datei (.xlsx) aus dem lokalen NetBase-Ordner.\n\nAndroid: Downloads/NetBase\niPhone: Dateien > Auf meinem iPhone > NetBase > NetBase\n\nDu kannst auch manuell eine bestimmte XLSX-Datei auswählen.';

  @override
  String get exportingContacts => 'Kontakte werden exportiert...';

  @override
  String get importingContacts => 'Kontakte werden importiert...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakte exportiert nach $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get importResults => 'Importergebnisse';

  @override
  String totalContactsProcessed(int count) {
    return 'Verarbeitete Kontakte: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Erfolgreich importiert: $count';
  }

  @override
  String errors(int count) {
    return 'Fehler: $count';
  }

  @override
  String get errorDetails => 'Fehlerdetails:';

  @override
  String andMoreErrors(int count) {
    return '... und $count weitere Fehler';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import abgeschlossen: $success/$total Kontakte importiert';
  }
}

/// The translations for German, as used in Austria (`de_AT`).
class AppLocalizationsDeAt extends AppLocalizationsDe {
  AppLocalizationsDeAt() : super('de_AT');

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Home';

  @override
  String get addContact => 'Kontakt hinzufügen';

  @override
  String get editContact => 'Kontakt bearbeiten';

  @override
  String get tags => 'Tags';

  @override
  String get settings => 'Einstellungen';

  @override
  String get appearance => 'Darstellung';

  @override
  String get language => 'Sprache';

  @override
  String get systemDefault => 'Systemeinstellung';

  @override
  String get followsDeviceLanguage => 'Verwendet die Gerätesprache';

  @override
  String get darkMode => 'Dunkler Modus';

  @override
  String get enabled => 'Aktiviert';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get xlsxExportStyle => 'XLSX-Exportstil';

  @override
  String get premiumAppearance => 'Premium-Darstellung';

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
  String get connectGoogleDrive => 'Google Drive verbinden';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Sicherungsdatei erstellen und Auto Backup aktivieren';

  @override
  String get googleDriveError => 'Google-Drive-Fehler';

  @override
  String get googleDriveConnected => 'Google Drive verbunden';

  @override
  String get connectedAccount => 'Verbundenes Konto';

  @override
  String get autoBackup => 'Auto Backup';

  @override
  String get backupNow => 'Jetzt sichern';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Aktuelle XLSX in Google Drive speichern';

  @override
  String get restoreFromGoogleDrive => 'Aus Google Drive wiederherstellen';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Neueste XLSX aus Google Drive importieren';

  @override
  String get disconnectGoogleDrive => 'Google Drive trennen';

  @override
  String get turnsOffAutoBackup => 'Deaktiviert Auto Backup auf diesem Gerät';

  @override
  String get lastDriveWarning => 'Letzte Drive-Warnung';

  @override
  String get dataManagement => 'Datenverwaltung';

  @override
  String get exportContacts => 'Kontakte exportieren';

  @override
  String get importContacts => 'Kontakte importieren';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'XLSX im lokalen NetBase-Ordner speichern';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Neueste XLSX aus dem NetBase-Ordner importieren';

  @override
  String get statistics => 'Statistiken';

  @override
  String get totalContacts => 'Kontakte insgesamt';

  @override
  String get favoriteContacts => 'Favorisierte Kontakte';

  @override
  String get totalTags => 'Tags insgesamt';

  @override
  String get about => 'Über die App';

  @override
  String get appVersion => 'App-Version';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get helpAndSupport => 'Hilfe & Support';

  @override
  String get privacyPolicyBody =>
      'NetBase-Datenschutzrichtlinie\n\n1. Datenerhebung\nNetBase speichert deine Kontaktinformationen lokal auf deinem Gerät. Wir erfassen oder übertragen deine personenbezogenen Daten nicht an externe Server.\n\n2. Datenspeicherung\nAlle Kontaktdaten werden lokal in einer SQLite-Datenbank gespeichert. Die optionale Sicherung in Google Drive erfordert deine ausdrückliche Zustimmung.\n\n3. Berechtigungen\nDie App kann Berechtigungen für Kontakte, Speicher und Kamera anfordern, um den vollen Funktionsumfang bereitzustellen.\n\n4. Dienste von Drittanbietern\nDie Google-Drive-Integration ist optional und unterliegt der Datenschutzrichtlinie von Google.';

  @override
  String get helpAndSupportBody =>
      'NetBase-Hilfe\n\nErste Schritte:\n• Tippe auf die +-Schaltfläche, um deinen ersten Kontakt hinzuzufügen\n• Verwende Tags, um Kontakte nach Interessen oder Gruppen zu organisieren\n• Wische Kontakte nach links, um sie als Favorit zu markieren\n• Wische Kontakte nach rechts, um sie zu löschen\n\nFunktionen:\n• Kontakte nach Name, E-Mail oder Telefon suchen\n• Nach Kategorien und Tags filtern\n• Unterstützung für dunkles und helles Design\n• Lokale Datenspeicherung für mehr Privatsphäre\n\nBrauchst du weitere Hilfe?\nSchreib uns an pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Löschen';

  @override
  String get close => 'Schließen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get share => 'Teilen';

  @override
  String get save => 'Speichern';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get favorite => 'Favorit';

  @override
  String get unfavorite => 'Aus Favoriten entfernen';

  @override
  String get chooseFile => 'Datei auswählen';

  @override
  String get importLatest => 'Neueste importieren';

  @override
  String get export => 'Exportieren';

  @override
  String get import => 'Importieren';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakte',
      one: '1 Kontakt',
      zero: '0 Kontakte',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Kontakte suchen...';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get showAllContacts => 'Alle Kontakte anzeigen';

  @override
  String get showFavoritesOnly => 'Nur Favoriten anzeigen';

  @override
  String get errorLoadingContacts => 'Fehler beim Laden der Kontakte';

  @override
  String get noContactsFound => 'Keine Kontakte gefunden';

  @override
  String get noContactsYet => 'Noch keine Kontakte';

  @override
  String get tryAdjustingFilters => 'Versuche, die Filter anzupassen';

  @override
  String get addFirstContactToStart =>
      'Füge deinen ersten Kontakt hinzu, um zu beginnen';

  @override
  String contactDeleted(Object name) {
    return '$name gelöscht';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name aktualisiert',
        'false': '$name erfolgreich hinzugefügt',
        'other': '$name gespeichert',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kontakt konnte nicht aktualisiert werden: $error',
        'false': 'Kontakt konnte nicht hinzugefügt werden: $error',
        'other': 'Kontakt konnte nicht gespeichert werden: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Grundinformationen';

  @override
  String get contactInformation => 'Kontaktinformationen';

  @override
  String get socialMedia => 'Social Media';

  @override
  String get noSocialLinksAdded => 'Keine Social-Media-Links hinzugefügt';

  @override
  String get addSocialLink => 'Social-Media-Link hinzufügen';

  @override
  String get editSocialLink => 'Social-Media-Link bearbeiten';

  @override
  String get platform => 'Plattform';

  @override
  String get customPlatformName => 'Eigener Plattformname';

  @override
  String get profileUrl => 'Profil-URL';

  @override
  String get urlCannotBeEmpty => 'URL darf nicht leer sein';

  @override
  String get other => 'Andere';

  @override
  String get workInformation => 'Arbeitsinformationen';

  @override
  String get organization => 'Organisation';

  @override
  String get additionalInformation => 'Zusätzliche Informationen';

  @override
  String get addToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get removeFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get addedToFavorites => 'Zu Favoriten hinzugefügt';

  @override
  String get removedFromFavorites => 'Aus Favoriten entfernt';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get contactCopiedToClipboard =>
      'Kontakt in die Zwischenablage kopiert';

  @override
  String get firstName => 'Vorname';

  @override
  String get lastName => 'Nachname';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-Mail';

  @override
  String get address => 'Adresse';

  @override
  String get website => 'Website';

  @override
  String get company => 'Unternehmen';

  @override
  String get jobTitle => 'Berufsbezeichnung';

  @override
  String get category => 'Kategorie';

  @override
  String get categories => 'Kategorien';

  @override
  String get notes => 'Notizen';

  @override
  String get saveContact => 'Kontakt speichern';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get savingContact => 'Kontakt wird gespeichert...';

  @override
  String get savingChanges => 'Änderungen werden gespeichert...';

  @override
  String get firstNameRequired => 'Vorname ist erforderlich';

  @override
  String get invalidEmail => 'Bitte gib eine gültige E-Mail-Adresse ein';

  @override
  String get invalidWebsite => 'Bitte gib eine gültige Website ein';

  @override
  String get contactUpdated => 'Kontakt aktualisiert';

  @override
  String get contactSaved => 'Kontakt gespeichert';

  @override
  String get failedToSaveContact => 'Kontakt konnte nicht gespeichert werden';

  @override
  String get deleteContact => 'Kontakt löschen';

  @override
  String confirmDeleteContact(Object name) {
    return 'Möchtest du $name wirklich löschen?';
  }

  @override
  String get searchTags => 'Tags suchen...';

  @override
  String get createTag => 'Tag erstellen';

  @override
  String get editTag => 'Tag bearbeiten';

  @override
  String get tagName => 'Tag-Name';

  @override
  String get enterTagName => 'Tag-Namen eingeben';

  @override
  String get tagNameRequired => 'Tag-Name ist erforderlich';

  @override
  String get tagNameTooLong => 'Tag-Name darf höchstens 50 Zeichen lang sein';

  @override
  String get color => 'Farbe';

  @override
  String get tagPreview => 'Tag-Vorschau';

  @override
  String get update => 'Aktualisieren';

  @override
  String tagCreated(Object name) {
    return 'Tag \"$name\" erstellt';
  }

  @override
  String tagUpdated(Object name) {
    return 'Tag \"$name\" aktualisiert';
  }

  @override
  String tagDeleted(Object name) {
    return 'Tag \"$name\" gelöscht';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Tag konnte nicht erstellt werden: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Tag konnte nicht aktualisiert werden: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Tag konnte nicht gelöscht werden: $error';
  }

  @override
  String get deleteTag => 'Tag löschen';

  @override
  String confirmDeleteTag(Object name) {
    return 'Möchtest du \"$name\" wirklich löschen?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakten',
      one: '1 Kontakt',
    );
    return 'Dieser Tag wird von $_temp0 verwendet. Er wird aus allen Kontakten entfernt.';
  }

  @override
  String get noTagsYet => 'Noch keine Tags';

  @override
  String get noTagsFound => 'Keine Tags gefunden';

  @override
  String get createFirstTag =>
      'Erstelle deinen ersten Tag, um Kontakte zu organisieren';

  @override
  String get tryDifferentSearch => 'Versuche einen anderen Suchbegriff';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakte',
      one: '1 Kontakt',
      zero: '0 Kontakte',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Tags suchen oder erstellen';

  @override
  String get selectedTags => 'Ausgewählte Tags';

  @override
  String get availableTags => 'Verfügbare Tags';

  @override
  String createTagNamed(Object name) {
    return '\"$name\" erstellen';
  }

  @override
  String get categoryPersonal => 'Privat';

  @override
  String get categoryWork => 'Arbeit';

  @override
  String get categoryFamily => 'Familie';

  @override
  String get categoryFriends => 'Freunde';

  @override
  String get categoryBusiness => 'Beruflich';

  @override
  String get xlsxExportStylePremium => 'XLSX-Exportstil (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Standard hell';

  @override
  String get xlsxStyleDarkMode => 'Dunkler Modus';

  @override
  String get xlsxStyleCorporateBlue => 'Unternehmensblau';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdgrün';

  @override
  String get xlsxStyleMidnightPurple => 'Mitternachtsviolett';

  @override
  String get xlsxStyleOceanTeal => 'Ozean-Teal';

  @override
  String get xlsxStyleRoseGold => 'Roségold';

  @override
  String get exportContactsDialog =>
      'NetBase speichert eine Excel-Datei (.xlsx) unter:\n\nAndroid: Downloads/NetBase\niPhone: Dateien > Auf meinem iPhone > NetBase > NetBase\n\nDie Datei enthält die Tabellen Contacts und Tags.';

  @override
  String get importContactsDialog =>
      'Importiere die neueste Excel-Datei (.xlsx) aus dem lokalen NetBase-Ordner.\n\nAndroid: Downloads/NetBase\niPhone: Dateien > Auf meinem iPhone > NetBase > NetBase\n\nDu kannst auch manuell eine bestimmte XLSX-Datei auswählen.';

  @override
  String get exportingContacts => 'Kontakte werden exportiert...';

  @override
  String get importingContacts => 'Kontakte werden importiert...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakte exportiert nach $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get importResults => 'Importergebnisse';

  @override
  String totalContactsProcessed(int count) {
    return 'Verarbeitete Kontakte: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Erfolgreich importiert: $count';
  }

  @override
  String errors(int count) {
    return 'Fehler: $count';
  }

  @override
  String get errorDetails => 'Fehlerdetails:';

  @override
  String andMoreErrors(int count) {
    return '... und $count weitere Fehler';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import abgeschlossen: $success/$total Kontakte importiert';
  }
}
