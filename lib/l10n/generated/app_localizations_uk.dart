// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Головна';

  @override
  String get addContact => 'Додати контакт';

  @override
  String get editContact => 'Редагувати контакт';

  @override
  String get tags => 'Теги';

  @override
  String get settings => 'Налаштування';

  @override
  String get appearance => 'Вигляд';

  @override
  String get language => 'Мова';

  @override
  String get systemDefault => 'Мова системи';

  @override
  String get followsDeviceLanguage => 'Використовує мову пристрою';

  @override
  String get darkMode => 'Темний режим';

  @override
  String get enabled => 'Увімкнено';

  @override
  String get disabled => 'Вимкнено';

  @override
  String get xlsxExportStyle => 'Стиль експорту XLSX';

  @override
  String get premiumAppearance => 'Преміальний вигляд';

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
  String get connectGoogleDrive => 'Підключити Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Створити файл резервної копії та ввімкнути автокопіювання';

  @override
  String get googleDriveError => 'Помилка Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive підключено';

  @override
  String get connectedAccount => 'Підключений акаунт';

  @override
  String get autoBackup => 'Автоматичне резервне копіювання';

  @override
  String get backupNow => 'Створити копію зараз';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Зберегти поточний XLSX у Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Відновити з Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Імпортувати найновіший XLSX з Google Drive';

  @override
  String get disconnectGoogleDrive => 'Відключити Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Вимикає автоматичне резервне копіювання на цьому пристрої';

  @override
  String get lastDriveWarning => 'Останнє попередження Drive';

  @override
  String get dataManagement => 'Керування даними';

  @override
  String get exportContacts => 'Експорт контактів';

  @override
  String get importContacts => 'Імпорт контактів';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Зберегти XLSX у локальну папку NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Імпортувати найновіший XLSX з папки NetBase';

  @override
  String get statistics => 'Статистика';

  @override
  String get totalContacts => 'Усього контактів';

  @override
  String get favoriteContacts => 'Обрані контакти';

  @override
  String get totalTags => 'Усього тегів';

  @override
  String get about => 'Про застосунок';

  @override
  String get appVersion => 'Версія застосунку';

  @override
  String get privacyPolicy => 'Політика конфіденційності';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Допомога та підтримка';

  @override
  String get privacyPolicyBody =>
      'Політика конфіденційності NetBase\n\n1. Збір даних\nNetBase зберігає вашу контактну інформацію локально на вашому пристрої. Ми не збираємо та не передаємо ваші персональні дані на зовнішні сервери.\n\n2. Зберігання даних\nУсі дані контактів зберігаються локально в базі даних SQLite. Необов’язкове резервне копіювання в Google Drive потребує вашої явної згоди.\n\n3. Дозволи\nЗастосунок може запитувати дозволи на доступ до контактів, сховища та камери для повної функціональності.\n\n4. Сторонні сервіси\nІнтеграція з Google Drive є необов’язковою та регулюється політикою конфіденційності Google.';

  @override
  String get helpAndSupportBody =>
      'Допомога NetBase\n\nПочаток роботи:\n• Натисніть кнопку +, щоб додати перший контакт\n• Використовуйте теги, щоб упорядковувати контакти за інтересами або групами\n• Проведіть контакт ліворуч, щоб додати його до обраного\n• Проведіть контакт праворуч, щоб видалити його\n\nМожливості:\n• Пошук контактів за іменем, email або телефоном\n• Фільтрація за категоріями та тегами\n• Підтримка темної та світлої теми\n• Локальне зберігання даних для приватності\n\nПотрібна додаткова допомога?\nЗв’яжіться з нами: pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Скасувати';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Видалити';

  @override
  String get close => 'Закрити';

  @override
  String get edit => 'Редагувати';

  @override
  String get share => 'Поділитися';

  @override
  String get save => 'Зберегти';

  @override
  String get retry => 'Повторити';

  @override
  String get undo => 'Скасувати дію';

  @override
  String get favorite => 'Обране';

  @override
  String get unfavorite => 'Прибрати з обраного';

  @override
  String get chooseFile => 'Вибрати файл';

  @override
  String get importLatest => 'Імпортувати найновіший';

  @override
  String get export => 'Експорт';

  @override
  String get import => 'Імпорт';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакту',
      many: '$count контактів',
      few: '$count контакти',
      one: '1 контакт',
      zero: '0 контактів',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Пошук контактів...';

  @override
  String get clearSearch => 'Очистити пошук';

  @override
  String get showAllContacts => 'Показати всі контакти';

  @override
  String get showFavoritesOnly => 'Показати лише обрані';

  @override
  String get errorLoadingContacts => 'Помилка завантаження контактів';

  @override
  String get noContactsFound => 'Контакти не знайдено';

  @override
  String get noContactsYet => 'Контактів ще немає';

  @override
  String get tryAdjustingFilters => 'Спробуйте змінити фільтри';

  @override
  String get addFirstContactToStart => 'Додайте перший контакт, щоб почати';

  @override
  String contactDeleted(Object name) {
    return '$name видалено';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name оновлено',
        'false': '$name успішно додано',
        'other': '$name збережено',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Не вдалося оновити контакт: $error',
        'false': 'Не вдалося додати контакт: $error',
        'other': 'Не вдалося зберегти контакт: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Основна інформація';

  @override
  String get contactInformation => 'Контактна інформація';

  @override
  String get socialMedia => 'Соціальні мережі';

  @override
  String get noSocialLinksAdded => 'Посилання на соцмережі не додано';

  @override
  String get addSocialLink => 'Додати посилання на соцмережу';

  @override
  String get editSocialLink => 'Редагувати посилання на соцмережу';

  @override
  String get platform => 'Платформа';

  @override
  String get customPlatformName => 'Власна назва платформи';

  @override
  String get profileUrl => 'URL профілю';

  @override
  String get urlCannotBeEmpty => 'URL не може бути порожнім';

  @override
  String get other => 'Інше';

  @override
  String get workInformation => 'Робоча інформація';

  @override
  String get organization => 'Організація';

  @override
  String get additionalInformation => 'Додаткова інформація';

  @override
  String get addToFavorites => 'Додати до обраного';

  @override
  String get removeFromFavorites => 'Прибрати з обраного';

  @override
  String get addedToFavorites => 'Додано до обраного';

  @override
  String get removedFromFavorites => 'Прибрано з обраного';

  @override
  String get copiedToClipboard => 'Скопійовано в буфер обміну';

  @override
  String get contactCopiedToClipboard => 'Контакт скопійовано в буфер обміну';

  @override
  String get firstName => 'Ім’я';

  @override
  String get lastName => 'Прізвище';

  @override
  String get phone => 'Телефон';

  @override
  String get email => 'Email';

  @override
  String get address => 'Адреса';

  @override
  String get website => 'Вебсайт';

  @override
  String get company => 'Компанія';

  @override
  String get jobTitle => 'Посада';

  @override
  String get category => 'Категорія';

  @override
  String get categories => 'Категорії';

  @override
  String get notes => 'Нотатки';

  @override
  String get saveContact => 'Зберегти контакт';

  @override
  String get saveChanges => 'Зберегти зміни';

  @override
  String get savingContact => 'Збереження контакту...';

  @override
  String get savingChanges => 'Збереження змін...';

  @override
  String get firstNameRequired => 'Ім’я обов’язкове';

  @override
  String get invalidEmail => 'Введіть коректний email';

  @override
  String get invalidWebsite => 'Введіть коректний вебсайт';

  @override
  String get contactUpdated => 'Контакт оновлено';

  @override
  String get contactSaved => 'Контакт збережено';

  @override
  String get failedToSaveContact => 'Не вдалося зберегти контакт';

  @override
  String get deleteContact => 'Видалити контакт';

  @override
  String confirmDeleteContact(Object name) {
    return 'Ви впевнені, що хочете видалити $name?';
  }

  @override
  String get searchTags => 'Пошук тегів...';

  @override
  String get createTag => 'Створити тег';

  @override
  String get editTag => 'Редагувати тег';

  @override
  String get tagName => 'Назва тега';

  @override
  String get enterTagName => 'Введіть назву тега';

  @override
  String get tagNameRequired => 'Назва тега обов’язкова';

  @override
  String get tagNameTooLong => 'Назва тега має містити не більше 50 символів';

  @override
  String get color => 'Колір';

  @override
  String get tagPreview => 'Попередній перегляд тега';

  @override
  String get update => 'Оновити';

  @override
  String tagCreated(Object name) {
    return 'Тег \"$name\" створено';
  }

  @override
  String tagUpdated(Object name) {
    return 'Тег \"$name\" оновлено';
  }

  @override
  String tagDeleted(Object name) {
    return 'Тег \"$name\" видалено';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Не вдалося створити тег: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Не вдалося оновити тег: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Не вдалося видалити тег: $error';
  }

  @override
  String get deleteTag => 'Видалити тег';

  @override
  String confirmDeleteTag(Object name) {
    return 'Ви впевнені, що хочете видалити \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакту',
      many: '$count контактах',
      few: '$count контактах',
      one: '1 контакті',
    );
    return 'Цей тег використовується в $_temp0. Його буде прибрано з усіх контактів.';
  }

  @override
  String get noTagsYet => 'Тегів ще немає';

  @override
  String get noTagsFound => 'Теги не знайдено';

  @override
  String get createFirstTag => 'Створіть перший тег, щоб упорядкувати контакти';

  @override
  String get tryDifferentSearch => 'Спробуйте інший пошуковий запит';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакту',
      many: '$count контактів',
      few: '$count контакти',
      one: '1 контакт',
      zero: '0 контактів',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Знайти або створити теги';

  @override
  String get selectedTags => 'Вибрані теги';

  @override
  String get availableTags => 'Доступні теги';

  @override
  String createTagNamed(Object name) {
    return 'Створити \"$name\"';
  }

  @override
  String get categoryPersonal => 'Особисте';

  @override
  String get categoryWork => 'Робота';

  @override
  String get categoryFamily => 'Сім’я';

  @override
  String get categoryFriends => 'Друзі';

  @override
  String get categoryBusiness => 'Бізнес';

  @override
  String get xlsxExportStylePremium => 'Стиль експорту XLSX (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Стандартний світлий';

  @override
  String get xlsxStyleDarkMode => 'Темний режим';

  @override
  String get xlsxStyleCorporateBlue => 'Корпоративний синій';

  @override
  String get xlsxStyleEmeraldGreen => 'Смарагдовий зелений';

  @override
  String get xlsxStyleMidnightPurple => 'Опівнічний фіолетовий';

  @override
  String get xlsxStyleOceanTeal => 'Океанський тіал';

  @override
  String get xlsxStyleRoseGold => 'Рожеве золото';

  @override
  String get exportContactsDialog =>
      'NetBase збереже файл Excel (.xlsx) у:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nФайл містить аркуші Contacts і Tags.';

  @override
  String get importContactsDialog =>
      'Імпортуйте найновіший файл Excel (.xlsx) з локальної папки NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nВи також можете вручну вибрати конкретний XLSX-файл.';

  @override
  String get exportingContacts => 'Експорт контактів...';

  @override
  String get importingContacts => 'Імпорт контактів...';

  @override
  String contactsExportedTo(Object path) {
    return 'Контакти експортовано до $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Помилка експорту: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Помилка імпорту: $error';
  }

  @override
  String get importResults => 'Результати імпорту';

  @override
  String totalContactsProcessed(int count) {
    return 'Усього оброблено контактів: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Успішно імпортовано: $count';
  }

  @override
  String errors(int count) {
    return 'Помилки: $count';
  }

  @override
  String get errorDetails => 'Деталі помилки:';

  @override
  String andMoreErrors(int count) {
    return '... і ще $count помилок';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Імпорт завершено: імпортовано $success/$total контактів';
  }
}
