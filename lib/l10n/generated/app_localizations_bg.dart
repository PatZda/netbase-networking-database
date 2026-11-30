// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Начало';

  @override
  String get addContact => 'Добавяне на контакт';

  @override
  String get editContact => 'Редактиране на контакт';

  @override
  String get tags => 'Тагове';

  @override
  String get settings => 'Настройки';

  @override
  String get appearance => 'Външен вид';

  @override
  String get language => 'Език';

  @override
  String get systemDefault => 'Системен език';

  @override
  String get followsDeviceLanguage => 'Използва езика на устройството';

  @override
  String get darkMode => 'Тъмен режим';

  @override
  String get enabled => 'Включено';

  @override
  String get disabled => 'Изключено';

  @override
  String get xlsxExportStyle => 'Стил за експортиране XLSX';

  @override
  String get premiumAppearance => 'Премиум външен вид';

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
  String get connectGoogleDrive => 'Свързване с Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Създаване на файл за архив и включване на автоматичен архив';

  @override
  String get googleDriveError => 'Грешка в Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive е свързан';

  @override
  String get connectedAccount => 'Свързан акаунт';

  @override
  String get autoBackup => 'Автоматичен архив';

  @override
  String get backupNow => 'Архивирай сега';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Запазване на текущия XLSX в Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Възстановяване от Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Импортиране на най-новия XLSX от Google Drive';

  @override
  String get disconnectGoogleDrive => 'Прекъсване на Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Изключва автоматичния архив на това устройство';

  @override
  String get lastDriveWarning => 'Последно предупреждение от Drive';

  @override
  String get dataManagement => 'Управление на данни';

  @override
  String get exportContacts => 'Експортиране на контакти';

  @override
  String get importContacts => 'Импортиране на контакти';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Запазване на XLSX в локалната папка NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Импортиране на най-новия XLSX от папката NetBase';

  @override
  String get statistics => 'Статистика';

  @override
  String get totalContacts => 'Общо контакти';

  @override
  String get favoriteContacts => 'Любими контакти';

  @override
  String get totalTags => 'Общо тагове';

  @override
  String get about => 'За приложението';

  @override
  String get appVersion => 'Версия на приложението';

  @override
  String get privacyPolicy => 'Политика за поверителност';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Помощ и поддръжка';

  @override
  String get privacyPolicyBody =>
      'Политика за поверителност на NetBase\n\n1. Събиране на данни\nNetBase съхранява информацията за контактите ви локално на вашето устройство. Не събираме и не изпращаме личните ви данни към външни сървъри.\n\n2. Съхранение на данни\nВсички данни за контактите се съхраняват локално чрез SQLite база данни. Незадължителният архив в Google Drive изисква вашето изрично съгласие.\n\n3. Разрешения\nПриложението може да поиска разрешения за контакти, хранилище и камера, за да предостави пълна функционалност.\n\n4. Услуги на трети страни\nИнтеграцията с Google Drive е незадължителна и следва политиката за поверителност на Google.';

  @override
  String get helpAndSupportBody =>
      'Помощ за NetBase\n\nПърви стъпки:\n• Докоснете бутона +, за да добавите първия си контакт\n• Използвайте тагове, за да организирате контактите по интереси или групи\n• Плъзнете контакт наляво, за да го маркирате като любим\n• Плъзнете контакт надясно, за да го изтриете\n\nФункции:\n• Търсене на контакти по име, имейл или телефон\n• Филтриране по категории и тагове\n• Поддръжка на тъмна/светла тема\n• Локално съхранение на данни за поверителност\n\nНуждаете се от още помощ?\nСвържете се с нас на pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Отказ';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Изтриване';

  @override
  String get close => 'Затваряне';

  @override
  String get edit => 'Редактиране';

  @override
  String get share => 'Споделяне';

  @override
  String get save => 'Запазване';

  @override
  String get retry => 'Опитайте отново';

  @override
  String get undo => 'Отмяна';

  @override
  String get favorite => 'Любим';

  @override
  String get unfavorite => 'Премахване от любими';

  @override
  String get chooseFile => 'Избор на файл';

  @override
  String get importLatest => 'Импортиране на най-новия';

  @override
  String get export => 'Експорт';

  @override
  String get import => 'Импорт';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта',
      one: '1 контакт',
      zero: '0 контакта',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Търсене в контакти...';

  @override
  String get clearSearch => 'Изчистване на търсенето';

  @override
  String get showAllContacts => 'Показване на всички контакти';

  @override
  String get showFavoritesOnly => 'Показване само на любими';

  @override
  String get errorLoadingContacts => 'Грешка при зареждане на контакти';

  @override
  String get noContactsFound => 'Не са намерени контакти';

  @override
  String get noContactsYet => 'Все още няма контакти';

  @override
  String get tryAdjustingFilters => 'Опитайте да промените филтрите';

  @override
  String get addFirstContactToStart =>
      'Добавете първия си контакт, за да започнете';

  @override
  String contactDeleted(Object name) {
    return '$name е изтрит';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name е обновен',
        'false': '$name е добавен успешно',
        'other': '$name е запазен',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Контактът не можа да бъде обновен: $error',
        'false': 'Контактът не можа да бъде добавен: $error',
        'other': 'Контактът не можа да бъде запазен: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Основна информация';

  @override
  String get contactInformation => 'Информация за контакт';

  @override
  String get socialMedia => 'Социални мрежи';

  @override
  String get noSocialLinksAdded => 'Няма добавени социални връзки';

  @override
  String get addSocialLink => 'Добавяне на социална връзка';

  @override
  String get editSocialLink => 'Редактиране на социална връзка';

  @override
  String get platform => 'Платформа';

  @override
  String get customPlatformName => 'Потребителско име на платформа';

  @override
  String get profileUrl => 'URL на профил';

  @override
  String get urlCannotBeEmpty => 'URL адресът не може да бъде празен';

  @override
  String get other => 'Друго';

  @override
  String get workInformation => 'Работна информация';

  @override
  String get organization => 'Организация';

  @override
  String get additionalInformation => 'Допълнителна информация';

  @override
  String get addToFavorites => 'Добавяне към любими';

  @override
  String get removeFromFavorites => 'Премахване от любими';

  @override
  String get addedToFavorites => 'Добавено към любими';

  @override
  String get removedFromFavorites => 'Премахнато от любими';

  @override
  String get copiedToClipboard => 'Копирано в клипборда';

  @override
  String get contactCopiedToClipboard => 'Контактът е копиран в клипборда';

  @override
  String get firstName => 'Име';

  @override
  String get lastName => 'Фамилия';

  @override
  String get phone => 'Телефон';

  @override
  String get email => 'Имейл';

  @override
  String get address => 'Адрес';

  @override
  String get website => 'Уебсайт';

  @override
  String get company => 'Компания';

  @override
  String get jobTitle => 'Длъжност';

  @override
  String get category => 'Категория';

  @override
  String get categories => 'Категории';

  @override
  String get notes => 'Бележки';

  @override
  String get saveContact => 'Запазване на контакт';

  @override
  String get saveChanges => 'Запазване на промените';

  @override
  String get savingContact => 'Контактът се запазва...';

  @override
  String get savingChanges => 'Промените се запазват...';

  @override
  String get firstNameRequired => 'Името е задължително';

  @override
  String get invalidEmail => 'Въведете валиден имейл';

  @override
  String get invalidWebsite => 'Въведете валиден уебсайт';

  @override
  String get contactUpdated => 'Контактът е обновен';

  @override
  String get contactSaved => 'Контактът е запазен';

  @override
  String get failedToSaveContact => 'Контактът не можа да бъде запазен';

  @override
  String get deleteContact => 'Изтриване на контакт';

  @override
  String confirmDeleteContact(Object name) {
    return 'Сигурни ли сте, че искате да изтриете $name?';
  }

  @override
  String get searchTags => 'Търсене на тагове...';

  @override
  String get createTag => 'Създаване на таг';

  @override
  String get editTag => 'Редактиране на таг';

  @override
  String get tagName => 'Име на таг';

  @override
  String get enterTagName => 'Въведете име на таг';

  @override
  String get tagNameRequired => 'Името на тага е задължително';

  @override
  String get tagNameTooLong => 'Името на тага трябва да е до 50 знака';

  @override
  String get color => 'Цвят';

  @override
  String get tagPreview => 'Преглед на таг';

  @override
  String get update => 'Обновяване';

  @override
  String tagCreated(Object name) {
    return 'Тагът \"$name\" е създаден';
  }

  @override
  String tagUpdated(Object name) {
    return 'Тагът \"$name\" е обновен';
  }

  @override
  String tagDeleted(Object name) {
    return 'Тагът \"$name\" е изтрит';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Тагът не можа да бъде създаден: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Тагът не можа да бъде обновен: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Тагът не можа да бъде изтрит: $error';
  }

  @override
  String get deleteTag => 'Изтриване на таг';

  @override
  String confirmDeleteTag(Object name) {
    return 'Сигурни ли сте, че искате да изтриете \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта',
      one: '1 контакт',
    );
    return 'Този таг се използва от $_temp0. Той ще бъде премахнат от всички контакти.';
  }

  @override
  String get noTagsYet => 'Все още няма тагове';

  @override
  String get noTagsFound => 'Не са намерени тагове';

  @override
  String get createFirstTag =>
      'Създайте първия си таг, за да организирате контактите';

  @override
  String get tryDifferentSearch => 'Опитайте с друга дума за търсене';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count контакта',
      one: '1 контакт',
      zero: '0 контакта',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Търсене или създаване на тагове';

  @override
  String get selectedTags => 'Избрани тагове';

  @override
  String get availableTags => 'Налични тагове';

  @override
  String createTagNamed(Object name) {
    return 'Създаване на \"$name\"';
  }

  @override
  String get categoryPersonal => 'Лично';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryFamily => 'Семейство';

  @override
  String get categoryFriends => 'Приятели';

  @override
  String get categoryBusiness => 'Бизнес';

  @override
  String get xlsxExportStylePremium => 'Стил за експортиране XLSX (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Стандартен светъл';

  @override
  String get xlsxStyleDarkMode => 'Тъмен режим';

  @override
  String get xlsxStyleCorporateBlue => 'Корпоративно синьо';

  @override
  String get xlsxStyleEmeraldGreen => 'Смарагдово зелено';

  @override
  String get xlsxStyleMidnightPurple => 'Полунощно лилаво';

  @override
  String get xlsxStyleOceanTeal => 'Океанско синьо-зелено';

  @override
  String get xlsxStyleRoseGold => 'Розово злато';

  @override
  String get exportContactsDialog =>
      'NetBase ще запази Excel файл (.xlsx) в:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nФайлът съдържа листовете Contacts и Tags.';

  @override
  String get importContactsDialog =>
      'Импортирайте най-новия Excel файл (.xlsx) от локалната папка NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nМожете също да изберете конкретен XLSX файл ръчно.';

  @override
  String get exportingContacts => 'Контактите се експортират...';

  @override
  String get importingContacts => 'Контактите се импортират...';

  @override
  String contactsExportedTo(Object path) {
    return 'Контактите са експортирани в $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Експортът е неуспешен: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Импортът е неуспешен: $error';
  }

  @override
  String get importResults => 'Резултати от импорта';

  @override
  String totalContactsProcessed(int count) {
    return 'Общо обработени контакти: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Успешно импортирани: $count';
  }

  @override
  String errors(int count) {
    return 'Грешки: $count';
  }

  @override
  String get errorDetails => 'Подробности за грешката:';

  @override
  String andMoreErrors(int count) {
    return '... и още $count грешки';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Импортът е завършен: импортирани са $success/$total контакта';
  }
}
