// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Главная';

  @override
  String get addContact => 'Добавить контакт';

  @override
  String get editContact => 'Редактировать контакт';

  @override
  String get tags => 'Теги';

  @override
  String get settings => 'Настройки';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get language => 'Язык';

  @override
  String get systemDefault => 'Системный язык';

  @override
  String get followsDeviceLanguage => 'Использует язык устройства';

  @override
  String get darkMode => 'Тёмный режим';

  @override
  String get enabled => 'Включено';

  @override
  String get disabled => 'Отключено';

  @override
  String get xlsxExportStyle => 'Стиль экспорта XLSX';

  @override
  String get premiumAppearance => 'Премиальный внешний вид';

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
  String get connectGoogleDrive => 'Подключить Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Создать файл резервной копии и включить автоbackup';

  @override
  String get googleDriveError => 'Ошибка Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive подключён';

  @override
  String get connectedAccount => 'Подключённый аккаунт';

  @override
  String get autoBackup => 'Автоматическое резервное копирование';

  @override
  String get backupNow => 'Создать резервную копию';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Сохранить текущий XLSX в Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Восстановить из Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Импортировать последний XLSX из Google Drive';

  @override
  String get disconnectGoogleDrive => 'Отключить Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Отключает автоматическое резервное копирование на этом устройстве';

  @override
  String get lastDriveWarning => 'Последнее предупреждение Drive';

  @override
  String get dataManagement => 'Управление данными';

  @override
  String get exportContacts => 'Экспорт контактов';

  @override
  String get importContacts => 'Импорт контактов';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Сохранить XLSX в локальную папку NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Импортировать последний XLSX из папки NetBase';

  @override
  String get statistics => 'Статистика';

  @override
  String get totalContacts => 'Всего контактов';

  @override
  String get favoriteContacts => 'Избранные контакты';

  @override
  String get totalTags => 'Всего тегов';

  @override
  String get about => 'О приложении';

  @override
  String get appVersion => 'Версия приложения';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Помощь и поддержка';

  @override
  String get privacyPolicyBody =>
      'Политика конфиденциальности NetBase\n\n1. Сбор данных\nNetBase хранит ваши контактные данные локально на вашем устройстве. Мы не собираем и не передаём ваши персональные данные на внешние серверы.\n\n2. Хранение данных\nВсе данные контактов хранятся локально в базе данных SQLite. Необязательное резервное копирование в Google Drive требует вашего явного согласия.\n\n3. Разрешения\nПриложение может запрашивать разрешения на доступ к контактам, хранилищу и камере для полноценной работы.\n\n4. Сторонние сервисы\nИнтеграция с Google Drive является необязательной и регулируется политикой конфиденциальности Google.';

  @override
  String get helpAndSupportBody =>
      'Помощь NetBase\n\nНачало работы:\n• Нажмите кнопку +, чтобы добавить первый контакт\n• Используйте теги, чтобы организовать контакты по интересам или группам\n• Смахните контакт влево, чтобы добавить его в избранное\n• Смахните контакт вправо, чтобы удалить его\n\nВозможности:\n• Поиск контактов по имени, email или телефону\n• Фильтрация по категориям и тегам\n• Поддержка тёмной и светлой темы\n• Локальное хранение данных для приватности\n\nНужна дополнительная помощь?\nСвяжитесь с нами: pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Отмена';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Удалить';

  @override
  String get close => 'Закрыть';

  @override
  String get edit => 'Редактировать';

  @override
  String get share => 'Поделиться';

  @override
  String get save => 'Сохранить';

  @override
  String get retry => 'Повторить';

  @override
  String get undo => 'Отменить';

  @override
  String get favorite => 'Избранное';

  @override
  String get unfavorite => 'Убрать из избранного';

  @override
  String get chooseFile => 'Выбрать файл';

  @override
  String get importLatest => 'Импортировать последний';

  @override
  String get export => 'Экспорт';

  @override
  String get import => 'Импорт';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта',
      many: '$count контактов',
      few: '$count контакта',
      one: '1 контакт',
      zero: '0 контактов',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Поиск контактов...';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get showAllContacts => 'Показать все контакты';

  @override
  String get showFavoritesOnly => 'Показать только избранные';

  @override
  String get errorLoadingContacts => 'Ошибка загрузки контактов';

  @override
  String get noContactsFound => 'Контакты не найдены';

  @override
  String get noContactsYet => 'Контактов пока нет';

  @override
  String get tryAdjustingFilters => 'Попробуйте изменить фильтры';

  @override
  String get addFirstContactToStart => 'Добавьте первый контакт, чтобы начать';

  @override
  String contactDeleted(Object name) {
    return '$name удалён';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name обновлён',
        'false': '$name успешно добавлен',
        'other': '$name сохранён',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Не удалось обновить контакт: $error',
        'false': 'Не удалось добавить контакт: $error',
        'other': 'Не удалось сохранить контакт: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Основная информация';

  @override
  String get contactInformation => 'Контактная информация';

  @override
  String get socialMedia => 'Социальные сети';

  @override
  String get noSocialLinksAdded => 'Ссылки на соцсети не добавлены';

  @override
  String get addSocialLink => 'Добавить ссылку на соцсеть';

  @override
  String get editSocialLink => 'Редактировать ссылку на соцсеть';

  @override
  String get platform => 'Платформа';

  @override
  String get customPlatformName => 'Название платформы';

  @override
  String get profileUrl => 'URL профиля';

  @override
  String get urlCannotBeEmpty => 'URL не может быть пустым';

  @override
  String get other => 'Другое';

  @override
  String get workInformation => 'Рабочая информация';

  @override
  String get organization => 'Организация';

  @override
  String get additionalInformation => 'Дополнительная информация';

  @override
  String get addToFavorites => 'Добавить в избранное';

  @override
  String get removeFromFavorites => 'Удалить из избранного';

  @override
  String get addedToFavorites => 'Добавлено в избранное';

  @override
  String get removedFromFavorites => 'Удалено из избранного';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get contactCopiedToClipboard => 'Контакт скопирован в буфер обмена';

  @override
  String get firstName => 'Имя';

  @override
  String get lastName => 'Фамилия';

  @override
  String get phone => 'Телефон';

  @override
  String get email => 'Email';

  @override
  String get address => 'Адрес';

  @override
  String get website => 'Веб-сайт';

  @override
  String get company => 'Компания';

  @override
  String get jobTitle => 'Должность';

  @override
  String get category => 'Категория';

  @override
  String get categories => 'Категории';

  @override
  String get notes => 'Заметки';

  @override
  String get saveContact => 'Сохранить контакт';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get savingContact => 'Сохранение контакта...';

  @override
  String get savingChanges => 'Сохранение изменений...';

  @override
  String get firstNameRequired => 'Имя обязательно';

  @override
  String get invalidEmail => 'Введите корректный email';

  @override
  String get invalidWebsite => 'Введите корректный веб-сайт';

  @override
  String get contactUpdated => 'Контакт обновлён';

  @override
  String get contactSaved => 'Контакт сохранён';

  @override
  String get failedToSaveContact => 'Не удалось сохранить контакт';

  @override
  String get deleteContact => 'Удалить контакт';

  @override
  String confirmDeleteContact(Object name) {
    return 'Вы уверены, что хотите удалить $name?';
  }

  @override
  String get searchTags => 'Поиск тегов...';

  @override
  String get createTag => 'Создать тег';

  @override
  String get editTag => 'Редактировать тег';

  @override
  String get tagName => 'Название тега';

  @override
  String get enterTagName => 'Введите название тега';

  @override
  String get tagNameRequired => 'Название тега обязательно';

  @override
  String get tagNameTooLong =>
      'Название тега должно быть не длиннее 50 символов';

  @override
  String get color => 'Цвет';

  @override
  String get tagPreview => 'Предпросмотр тега';

  @override
  String get update => 'Обновить';

  @override
  String tagCreated(Object name) {
    return 'Тег \"$name\" создан';
  }

  @override
  String tagUpdated(Object name) {
    return 'Тег \"$name\" обновлён';
  }

  @override
  String tagDeleted(Object name) {
    return 'Тег \"$name\" удалён';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Не удалось создать тег: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Не удалось обновить тег: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Не удалось удалить тег: $error';
  }

  @override
  String get deleteTag => 'Удалить тег';

  @override
  String confirmDeleteTag(Object name) {
    return 'Вы уверены, что хотите удалить \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта',
      many: '$count контактах',
      few: '$count контактах',
      one: '1 контакте',
    );
    return 'Этот тег используется в $_temp0. Он будет удалён из всех контактов.';
  }

  @override
  String get noTagsYet => 'Тегов пока нет';

  @override
  String get noTagsFound => 'Теги не найдены';

  @override
  String get createFirstTag =>
      'Создайте первый тег, чтобы организовать контакты';

  @override
  String get tryDifferentSearch => 'Попробуйте другой поисковый запрос';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта',
      many: '$count контактов',
      few: '$count контакта',
      one: '1 контакт',
      zero: '0 контактов',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Найти или создать теги';

  @override
  String get selectedTags => 'Выбранные теги';

  @override
  String get availableTags => 'Доступные теги';

  @override
  String createTagNamed(Object name) {
    return 'Создать \"$name\"';
  }

  @override
  String get categoryPersonal => 'Личное';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryFamily => 'Семья';

  @override
  String get categoryFriends => 'Друзья';

  @override
  String get categoryBusiness => 'Бизнес';

  @override
  String get xlsxExportStylePremium => 'Стиль экспорта XLSX (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Стандартный светлый';

  @override
  String get xlsxStyleDarkMode => 'Тёмный режим';

  @override
  String get xlsxStyleCorporateBlue => 'Корпоративный синий';

  @override
  String get xlsxStyleEmeraldGreen => 'Изумрудный зелёный';

  @override
  String get xlsxStyleMidnightPurple => 'Полуночный фиолетовый';

  @override
  String get xlsxStyleOceanTeal => 'Океанский тиал';

  @override
  String get xlsxStyleRoseGold => 'Розовое золото';

  @override
  String get exportContactsDialog =>
      'NetBase сохранит файл Excel (.xlsx) в:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nФайл содержит листы Contacts и Tags.';

  @override
  String get importContactsDialog =>
      'Импортируйте последний файл Excel (.xlsx) из локальной папки NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nВы также можете выбрать конкретный XLSX-файл вручную.';

  @override
  String get exportingContacts => 'Экспорт контактов...';

  @override
  String get importingContacts => 'Импорт контактов...';

  @override
  String contactsExportedTo(Object path) {
    return 'Контакты экспортированы в $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Ошибка импорта: $error';
  }

  @override
  String get importResults => 'Результаты импорта';

  @override
  String totalContactsProcessed(int count) {
    return 'Всего обработано контактов: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Успешно импортировано: $count';
  }

  @override
  String errors(int count) {
    return 'Ошибки: $count';
  }

  @override
  String get errorDetails => 'Подробности ошибки:';

  @override
  String andMoreErrors(int count) {
    return '... и ещё $count ошибок';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Импорт завершён: импортировано $success/$total контактов';
  }
}
