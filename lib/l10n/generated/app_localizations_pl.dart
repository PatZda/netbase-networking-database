// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Home';

  @override
  String get addContact => 'Dodaj kontakt';

  @override
  String get editContact => 'Edytuj kontakt';

  @override
  String get tags => 'Tagi';

  @override
  String get settings => 'Ustawienia';

  @override
  String get appearance => 'Wygląd';

  @override
  String get language => 'Język';

  @override
  String get systemDefault => 'Język systemu';

  @override
  String get followsDeviceLanguage => 'Używa języka urządzenia';

  @override
  String get darkMode => 'Tryb ciemny';

  @override
  String get enabled => 'Włączony';

  @override
  String get disabled => 'Wyłączony';

  @override
  String get xlsxExportStyle => 'Styl eksportu XLSX';

  @override
  String get premiumAppearance => 'Wygląd premium';

  @override
  String get premium => 'Premium';

  @override
  String get upgradeToPremium => 'Kup Premium taniej';

  @override
  String get premiumDescription =>
      'Odblokuj nielimitowane kontakty, backup Google Drive, wszystkie style XLSX i przyszłe aktualizacje.';

  @override
  String get premiumLaunchOffer =>
      'Oferta startowa: Premium Lifetime teraz taniej.';

  @override
  String premiumPriceInfo(Object price) {
    return 'Dzisiaj: $price. Późniejsza cena regularna: 79,99 zł.';
  }

  @override
  String get freeVsPremium => 'Free vs Premium';

  @override
  String get freeContactsLimit => 'Free: maksymalnie 10 kontaktów';

  @override
  String get freeGoogleDriveLocked => 'Free: backup Google Drive zablokowany';

  @override
  String get freeStandardXlsxOnly => 'Free: tylko styl XLSX Standard Light';

  @override
  String get premiumUnlimitedContacts => 'Premium: nielimitowane kontakty';

  @override
  String get premiumGoogleDrive =>
      'Premium: backup i przywracanie Google Drive';

  @override
  String get premiumAllXlsxStyles => 'Premium: wszystkie style XLSX';

  @override
  String get premiumFutureUpdates => 'Premium: przyszłe aktualizacje w cenie';

  @override
  String get buyPremium => 'Kup Premium';

  @override
  String get restorePurchases => 'Przywróć zakup';

  @override
  String get premiumActive => 'Premium aktywne';

  @override
  String get loading => 'Ładowanie...';

  @override
  String get premiumRequired => 'Wymagane Premium';

  @override
  String get contactLimitReachedMessage =>
      'Wersja free pozwala zapisać maksymalnie 10 kontaktów. Kup Premium, żeby dodawać kolejne kontakty.';

  @override
  String get googleDrivePremiumMessage =>
      'Backup Google Drive jest dostępny w Premium.';

  @override
  String get xlsxStylePremiumMessage =>
      'Dodatkowe style XLSX są dostępne w Premium.';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get connectGoogleDrive => 'Połącz Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Utwórz plik kopii i włącz Auto Backup';

  @override
  String get googleDriveError => 'Błąd Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive połączony';

  @override
  String get connectedAccount => 'Połączone konto';

  @override
  String get autoBackup => 'Auto Backup';

  @override
  String get backupNow => 'Backup teraz';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Zapisz aktualny XLSX w Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Przywróć z Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importuj najnowszy XLSX z Google Drive';

  @override
  String get disconnectGoogleDrive => 'Odłącz Google Drive';

  @override
  String get turnsOffAutoBackup => 'Wyłącza Auto Backup na tym urządzeniu';

  @override
  String get lastDriveWarning => 'Ostatnie ostrzeżenie Drive';

  @override
  String get dataManagement => 'Zarządzanie danymi';

  @override
  String get exportContacts => 'Eksport kontaktów';

  @override
  String get importContacts => 'Import kontaktów';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Zapisz XLSX w lokalnym folderze NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importuj najnowszy XLSX z folderu NetBase';

  @override
  String get statistics => 'Statystyki';

  @override
  String get totalContacts => 'Wszystkie kontakty';

  @override
  String get favoriteContacts => 'Ulubione kontakty';

  @override
  String get totalTags => 'Wszystkie tagi';

  @override
  String get about => 'O aplikacji';

  @override
  String get appVersion => 'Wersja aplikacji';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get termsOfService => 'Regulamin';

  @override
  String get helpAndSupport => 'Pomoc i wsparcie';

  @override
  String get privacyPolicyBody =>
      'Polityka prywatności NetBase\n\n1. Zbieranie danych\nNetBase przechowuje informacje o kontaktach lokalnie na Twoim urządzeniu. Nie zbieramy ani nie wysyłamy Twoich danych osobowych na zewnętrzne serwery.\n\n2. Przechowywanie danych\nWszystkie dane kontaktów są przechowywane lokalnie w bazie SQLite. Opcjonalny backup na Google Drive wymaga Twojej wyraźnej zgody.\n\n3. Uprawnienia\nAplikacja może prosić o dostęp do kontaktów, pamięci i aparatu, aby zapewnić pełną funkcjonalność.\n\n4. Usługi zewnętrzne\nIntegracja z Google Drive jest opcjonalna i podlega polityce prywatności Google.';

  @override
  String get helpAndSupportBody =>
      'Pomoc NetBase\n\nPierwsze kroki:\n• Dotknij przycisku +, aby dodać pierwszy kontakt\n• Używaj tagów, aby organizować kontakty według zainteresowań lub grup\n• Przesuń kontakt w lewo, aby oznaczyć go jako ulubiony\n• Przesuń kontakt w prawo, aby go usunąć\n\nFunkcje:\n• Szukaj kontaktów po imieniu, e-mailu lub telefonie\n• Filtruj po kategoriach i tagach\n• Obsługa ciemnego i jasnego motywu\n• Lokalne przechowywanie danych dla prywatności\n\nPotrzebujesz więcej pomocy?\nNapisz do nas: pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Anuluj';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Usuń';

  @override
  String get close => 'Zamknij';

  @override
  String get edit => 'Edytuj';

  @override
  String get share => 'Udostępnij';

  @override
  String get save => 'Zapisz';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get undo => 'Cofnij';

  @override
  String get favorite => 'Ulubione';

  @override
  String get unfavorite => 'Usuń z ulubionych';

  @override
  String get chooseFile => 'Wybierz plik';

  @override
  String get importLatest => 'Importuj najnowszy';

  @override
  String get export => 'Eksportuj';

  @override
  String get import => 'Importuj';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktu',
      many: '$count kontaktów',
      few: '$count kontakty',
      one: '1 kontakt',
      zero: '0 kontaktów',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Szukaj kontaktów...';

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get showAllContacts => 'Pokaż wszystkie kontakty';

  @override
  String get showFavoritesOnly => 'Pokaż tylko ulubione';

  @override
  String get errorLoadingContacts => 'Błąd ładowania kontaktów';

  @override
  String get noContactsFound => 'Nie znaleziono kontaktów';

  @override
  String get noContactsYet => 'Brak kontaktów';

  @override
  String get tryAdjustingFilters => 'Spróbuj zmienić filtry';

  @override
  String get addFirstContactToStart => 'Dodaj pierwszy kontakt, żeby zacząć';

  @override
  String contactDeleted(Object name) {
    return '$name usunięty';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name zaktualizowany',
        'false': '$name dodany',
        'other': '$name zapisany',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Nie udało się zaktualizować kontaktu: $error',
        'false': 'Nie udało się dodać kontaktu: $error',
        'other': 'Nie udało się zapisać kontaktu: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Podstawowe informacje';

  @override
  String get contactInformation => 'Informacje kontaktowe';

  @override
  String get socialMedia => 'Social media';

  @override
  String get noSocialLinksAdded => 'Brak linków social media';

  @override
  String get addSocialLink => 'Dodaj link social media';

  @override
  String get editSocialLink => 'Edytuj link social media';

  @override
  String get platform => 'Platforma';

  @override
  String get customPlatformName => 'Nazwa własnej platformy';

  @override
  String get profileUrl => 'URL profilu';

  @override
  String get urlCannotBeEmpty => 'URL nie może być pusty';

  @override
  String get other => 'Inne';

  @override
  String get workInformation => 'Informacje o pracy';

  @override
  String get organization => 'Organizacja';

  @override
  String get additionalInformation => 'Dodatkowe informacje';

  @override
  String get addToFavorites => 'Dodaj do ulubionych';

  @override
  String get removeFromFavorites => 'Usuń z ulubionych';

  @override
  String get addedToFavorites => 'Dodano do ulubionych';

  @override
  String get removedFromFavorites => 'Usunięto z ulubionych';

  @override
  String get copiedToClipboard => 'Skopiowano do schowka';

  @override
  String get contactCopiedToClipboard => 'Kontakt skopiowany do schowka';

  @override
  String get firstName => 'Imię';

  @override
  String get lastName => 'Nazwisko';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'Email';

  @override
  String get address => 'Adres';

  @override
  String get website => 'Strona www';

  @override
  String get company => 'Firma';

  @override
  String get jobTitle => 'Stanowisko';

  @override
  String get category => 'Kategoria';

  @override
  String get categories => 'Kategorie';

  @override
  String get notes => 'Notatki';

  @override
  String get saveContact => 'Zapisz kontakt';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get savingContact => 'Zapisywanie kontaktu...';

  @override
  String get savingChanges => 'Zapisywanie zmian...';

  @override
  String get firstNameRequired => 'Imię jest wymagane';

  @override
  String get invalidEmail => 'Wpisz poprawny email';

  @override
  String get invalidWebsite => 'Wpisz poprawny adres strony';

  @override
  String get contactUpdated => 'Kontakt zaktualizowany';

  @override
  String get contactSaved => 'Kontakt zapisany';

  @override
  String get failedToSaveContact => 'Nie udało się zapisać kontaktu';

  @override
  String get deleteContact => 'Usuń kontakt';

  @override
  String confirmDeleteContact(Object name) {
    return 'Czy na pewno usunąć kontakt $name?';
  }

  @override
  String get searchTags => 'Szukaj tagów...';

  @override
  String get createTag => 'Utwórz tag';

  @override
  String get editTag => 'Edytuj tag';

  @override
  String get tagName => 'Nazwa taga';

  @override
  String get enterTagName => 'Wpisz nazwę taga';

  @override
  String get tagNameRequired => 'Nazwa taga jest wymagana';

  @override
  String get tagNameTooLong => 'Nazwa taga może mieć maksymalnie 50 znaków';

  @override
  String get color => 'Kolor';

  @override
  String get tagPreview => 'Podgląd taga';

  @override
  String get update => 'Aktualizuj';

  @override
  String tagCreated(Object name) {
    return 'Tag \"$name\" utworzony';
  }

  @override
  String tagUpdated(Object name) {
    return 'Tag \"$name\" zaktualizowany';
  }

  @override
  String tagDeleted(Object name) {
    return 'Tag \"$name\" usunięty';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Nie udało się utworzyć tagu: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Nie udało się zaktualizować taga: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Nie udało się usunąć taga: $error';
  }

  @override
  String get deleteTag => 'Usuń tag';

  @override
  String confirmDeleteTag(Object name) {
    return 'Czy na pewno usunąć \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktu',
      many: '$count kontaktów',
      few: '$count kontakty',
      one: '1 kontakt',
    );
    return 'Ten tag jest używany przez $_temp0. Zostanie usunięty ze wszystkich kontaktów.';
  }

  @override
  String get noTagsYet => 'Brak tagów';

  @override
  String get noTagsFound => 'Nie znaleziono tagów';

  @override
  String get createFirstTag =>
      'Utwórz pierwszy tag, żeby uporządkować kontakty';

  @override
  String get tryDifferentSearch => 'Spróbuj innego wyszukiwania';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontaktu',
      many: '$count kontaktów',
      few: '$count kontakty',
      one: '1 kontakt',
      zero: '0 kontaktów',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Szukaj lub twórz tagi';

  @override
  String get selectedTags => 'Wybrane tagi';

  @override
  String get availableTags => 'Dostępne tagi';

  @override
  String createTagNamed(Object name) {
    return 'Utwórz \"$name\"';
  }

  @override
  String get categoryPersonal => 'Prywatne';

  @override
  String get categoryWork => 'Praca';

  @override
  String get categoryFamily => 'Rodzina';

  @override
  String get categoryFriends => 'Znajomi';

  @override
  String get categoryBusiness => 'Biznes';

  @override
  String get xlsxExportStylePremium => 'Styl eksportu XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Standardowy jasny';

  @override
  String get xlsxStyleDarkMode => 'Tryb ciemny';

  @override
  String get xlsxStyleCorporateBlue => 'Firmowy niebieski';

  @override
  String get xlsxStyleEmeraldGreen => 'Szmaragdowy zielony';

  @override
  String get xlsxStyleMidnightPurple => 'Północny fiolet';

  @override
  String get xlsxStyleOceanTeal => 'Oceaniczny teal';

  @override
  String get xlsxStyleRoseGold => 'Różowe złoto';

  @override
  String get exportContactsDialog =>
      'NetBase zapisze plik Excel (.xlsx) w:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nPlik zawiera arkusze Contacts i Tags.';

  @override
  String get importContactsDialog =>
      'Importuj najnowszy plik Excel (.xlsx) z lokalnego folderu NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nMożesz też ręcznie wybrać konkretny plik XLSX.';

  @override
  String get exportingContacts => 'Eksportowanie kontaktów...';

  @override
  String get importingContacts => 'Importowanie kontaktów...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kontakty wyeksportowane do $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Eksport nieudany: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Import nieudany: $error';
  }

  @override
  String get importResults => 'Wyniki importu';

  @override
  String totalContactsProcessed(int count) {
    return 'Przetworzone kontakty: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Pomyślnie zaimportowano: $count';
  }

  @override
  String errors(int count) {
    return 'Błędy: $count';
  }

  @override
  String get errorDetails => 'Szczegóły błędów:';

  @override
  String andMoreErrors(int count) {
    return '... oraz $count kolejnych błędów';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import zakończony: $success/$total kontaktów zaimportowano';
  }
}
