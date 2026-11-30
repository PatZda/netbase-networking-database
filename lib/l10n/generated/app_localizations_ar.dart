// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'الرئيسية';

  @override
  String get addContact => 'إضافة جهة اتصال';

  @override
  String get editContact => 'تعديل جهة الاتصال';

  @override
  String get tags => 'الوسوم';

  @override
  String get settings => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get language => 'اللغة';

  @override
  String get systemDefault => 'افتراضي النظام';

  @override
  String get followsDeviceLanguage => 'يستخدم لغة الجهاز';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get enabled => 'مفعّل';

  @override
  String get disabled => 'معطّل';

  @override
  String get xlsxExportStyle => 'نمط تصدير XLSX';

  @override
  String get premiumAppearance => 'مظهر مميز';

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
  String get connectGoogleDrive => 'الاتصال بـ Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'إنشاء ملف نسخة احتياطية وتفعيل النسخ الاحتياطي التلقائي';

  @override
  String get googleDriveError => 'خطأ في Google Drive';

  @override
  String get googleDriveConnected => 'تم الاتصال بـ Google Drive';

  @override
  String get connectedAccount => 'الحساب المتصل';

  @override
  String get autoBackup => 'النسخ الاحتياطي التلقائي';

  @override
  String get backupNow => 'نسخ احتياطي الآن';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'حفظ ملف XLSX الحالي في Google Drive';

  @override
  String get restoreFromGoogleDrive => 'استعادة من Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'استيراد أحدث ملف XLSX من Google Drive';

  @override
  String get disconnectGoogleDrive => 'قطع الاتصال بـ Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'يوقف النسخ الاحتياطي التلقائي على هذا الجهاز';

  @override
  String get lastDriveWarning => 'آخر تحذير من Drive';

  @override
  String get dataManagement => 'إدارة البيانات';

  @override
  String get exportContacts => 'تصدير جهات الاتصال';

  @override
  String get importContacts => 'استيراد جهات الاتصال';

  @override
  String get saveXlsxToLocalNetBaseFolder => 'حفظ XLSX في مجلد NetBase المحلي';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'استيراد أحدث XLSX من مجلد NetBase';

  @override
  String get statistics => 'الإحصاءات';

  @override
  String get totalContacts => 'إجمالي جهات الاتصال';

  @override
  String get favoriteContacts => 'جهات الاتصال المفضلة';

  @override
  String get totalTags => 'إجمالي الوسوم';

  @override
  String get about => 'حول التطبيق';

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'المساعدة والدعم';

  @override
  String get privacyPolicyBody =>
      'سياسة خصوصية NetBase\n\n1. جمع البيانات\nيحفظ NetBase معلومات جهات الاتصال محليًا على جهازك. نحن لا نجمع بياناتك الشخصية ولا نرسلها إلى خوادم خارجية.\n\n2. تخزين البيانات\nيتم تخزين جميع بيانات جهات الاتصال محليًا باستخدام قاعدة بيانات SQLite. يتطلب النسخ الاحتياطي الاختياري إلى Google Drive موافقتك الصريحة.\n\n3. الأذونات\nقد يطلب التطبيق أذونات لجهات الاتصال والتخزين والكاميرا لتوفير الوظائف الكاملة.\n\n4. خدمات الطرف الثالث\nتكامل Google Drive اختياري ويتبع سياسة خصوصية Google.';

  @override
  String get helpAndSupportBody =>
      'مساعدة NetBase\n\nالبدء:\n• اضغط زر + لإضافة أول جهة اتصال\n• استخدم الوسوم لتنظيم جهات الاتصال حسب الاهتمامات أو المجموعات\n• اسحب جهة الاتصال إلى اليسار لوضعها في المفضلة\n• اسحب جهة الاتصال إلى اليمين لحذفها\n\nالميزات:\n• البحث عن جهات الاتصال بالاسم أو البريد الإلكتروني أو الهاتف\n• التصفية حسب الفئات والوسوم\n• دعم الوضع الداكن والفاتح\n• تخزين محلي للبيانات من أجل الخصوصية\n\nهل تحتاج إلى مزيد من المساعدة؟\nتواصل معنا عبر pat.zdziabek@gmail.com';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ok => 'موافق';

  @override
  String get delete => 'حذف';

  @override
  String get close => 'إغلاق';

  @override
  String get edit => 'تعديل';

  @override
  String get share => 'مشاركة';

  @override
  String get save => 'حفظ';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get undo => 'تراجع';

  @override
  String get favorite => 'مفضل';

  @override
  String get unfavorite => 'إزالة من المفضلة';

  @override
  String get chooseFile => 'اختيار ملف';

  @override
  String get importLatest => 'استيراد الأحدث';

  @override
  String get export => 'تصدير';

  @override
  String get import => 'استيراد';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة اتصال',
      many: '$count جهة اتصال',
      few: '$count جهات اتصال',
      two: 'جهتا اتصال',
      one: 'جهة اتصال واحدة',
      zero: '0 جهة اتصال',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'البحث في جهات الاتصال...';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get showAllContacts => 'عرض كل جهات الاتصال';

  @override
  String get showFavoritesOnly => 'عرض المفضلة فقط';

  @override
  String get errorLoadingContacts => 'خطأ في تحميل جهات الاتصال';

  @override
  String get noContactsFound => 'لم يتم العثور على جهات اتصال';

  @override
  String get noContactsYet => 'لا توجد جهات اتصال بعد';

  @override
  String get tryAdjustingFilters => 'جرّب تعديل عوامل التصفية';

  @override
  String get addFirstContactToStart => 'أضف أول جهة اتصال للبدء';

  @override
  String contactDeleted(Object name) {
    return 'تم حذف $name';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'تم تحديث $name',
        'false': 'تمت إضافة $name بنجاح',
        'other': 'تم حفظ $name',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'تعذر تحديث جهة الاتصال: $error',
        'false': 'تعذر إضافة جهة الاتصال: $error',
        'other': 'تعذر حفظ جهة الاتصال: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'المعلومات الأساسية';

  @override
  String get contactInformation => 'معلومات الاتصال';

  @override
  String get socialMedia => 'وسائل التواصل الاجتماعي';

  @override
  String get noSocialLinksAdded => 'لم تتم إضافة روابط اجتماعية';

  @override
  String get addSocialLink => 'إضافة رابط اجتماعي';

  @override
  String get editSocialLink => 'تعديل الرابط الاجتماعي';

  @override
  String get platform => 'المنصة';

  @override
  String get customPlatformName => 'اسم منصة مخصص';

  @override
  String get profileUrl => 'رابط الملف الشخصي';

  @override
  String get urlCannotBeEmpty => 'لا يمكن أن يكون الرابط فارغًا';

  @override
  String get other => 'أخرى';

  @override
  String get workInformation => 'معلومات العمل';

  @override
  String get organization => 'المؤسسة';

  @override
  String get additionalInformation => 'معلومات إضافية';

  @override
  String get addToFavorites => 'إضافة إلى المفضلة';

  @override
  String get removeFromFavorites => 'إزالة من المفضلة';

  @override
  String get addedToFavorites => 'تمت الإضافة إلى المفضلة';

  @override
  String get removedFromFavorites => 'تمت الإزالة من المفضلة';

  @override
  String get copiedToClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get contactCopiedToClipboard => 'تم نسخ جهة الاتصال إلى الحافظة';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get phone => 'الهاتف';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get address => 'العنوان';

  @override
  String get website => 'الموقع الإلكتروني';

  @override
  String get company => 'الشركة';

  @override
  String get jobTitle => 'المسمى الوظيفي';

  @override
  String get category => 'الفئة';

  @override
  String get categories => 'الفئات';

  @override
  String get notes => 'ملاحظات';

  @override
  String get saveContact => 'حفظ جهة الاتصال';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get savingContact => 'جارٍ حفظ جهة الاتصال...';

  @override
  String get savingChanges => 'جارٍ حفظ التغييرات...';

  @override
  String get firstNameRequired => 'الاسم الأول مطلوب';

  @override
  String get invalidEmail => 'يرجى إدخال بريد إلكتروني صالح';

  @override
  String get invalidWebsite => 'يرجى إدخال موقع إلكتروني صالح';

  @override
  String get contactUpdated => 'تم تحديث جهة الاتصال';

  @override
  String get contactSaved => 'تم حفظ جهة الاتصال';

  @override
  String get failedToSaveContact => 'تعذر حفظ جهة الاتصال';

  @override
  String get deleteContact => 'حذف جهة الاتصال';

  @override
  String confirmDeleteContact(Object name) {
    return 'هل أنت متأكد أنك تريد حذف $name؟';
  }

  @override
  String get searchTags => 'البحث في الوسوم...';

  @override
  String get createTag => 'إنشاء وسم';

  @override
  String get editTag => 'تعديل الوسم';

  @override
  String get tagName => 'اسم الوسم';

  @override
  String get enterTagName => 'أدخل اسم الوسم';

  @override
  String get tagNameRequired => 'اسم الوسم مطلوب';

  @override
  String get tagNameTooLong => 'يجب ألا يتجاوز اسم الوسم 50 حرفًا';

  @override
  String get color => 'اللون';

  @override
  String get tagPreview => 'معاينة الوسم';

  @override
  String get update => 'تحديث';

  @override
  String tagCreated(Object name) {
    return 'تم إنشاء الوسم \"$name\"';
  }

  @override
  String tagUpdated(Object name) {
    return 'تم تحديث الوسم \"$name\"';
  }

  @override
  String tagDeleted(Object name) {
    return 'تم حذف الوسم \"$name\"';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'تعذر إنشاء الوسم: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'تعذر تحديث الوسم: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'تعذر حذف الوسم: $error';
  }

  @override
  String get deleteTag => 'حذف الوسم';

  @override
  String confirmDeleteTag(Object name) {
    return 'هل أنت متأكد أنك تريد حذف \"$name\"؟';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة اتصال',
      many: '$count جهة اتصال',
      few: '$count جهات اتصال',
      two: 'جهتي اتصال',
      one: 'جهة اتصال واحدة',
    );
    return 'هذا الوسم مستخدم في $_temp0. ستتم إزالته من كل جهات الاتصال.';
  }

  @override
  String get noTagsYet => 'لا توجد وسوم بعد';

  @override
  String get noTagsFound => 'لم يتم العثور على وسوم';

  @override
  String get createFirstTag => 'أنشئ أول وسم لتنظيم جهات الاتصال';

  @override
  String get tryDifferentSearch => 'جرّب عبارة بحث أخرى';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة اتصال',
      many: '$count جهة اتصال',
      few: '$count جهات اتصال',
      two: 'جهتا اتصال',
      one: 'جهة اتصال واحدة',
      zero: '0 جهة اتصال',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'البحث عن وسوم أو إنشاؤها';

  @override
  String get selectedTags => 'الوسوم المحددة';

  @override
  String get availableTags => 'الوسوم المتاحة';

  @override
  String createTagNamed(Object name) {
    return 'إنشاء \"$name\"';
  }

  @override
  String get categoryPersonal => 'شخصي';

  @override
  String get categoryWork => 'العمل';

  @override
  String get categoryFamily => 'العائلة';

  @override
  String get categoryFriends => 'الأصدقاء';

  @override
  String get categoryBusiness => 'الأعمال';

  @override
  String get xlsxExportStylePremium => 'نمط تصدير XLSX (مميز)';

  @override
  String get xlsxStyleStandardLight => 'فاتح قياسي';

  @override
  String get xlsxStyleDarkMode => 'الوضع الداكن';

  @override
  String get xlsxStyleCorporateBlue => 'أزرق مؤسسي';

  @override
  String get xlsxStyleEmeraldGreen => 'أخضر زمردي';

  @override
  String get xlsxStyleMidnightPurple => 'بنفسجي منتصف الليل';

  @override
  String get xlsxStyleOceanTeal => 'أزرق مخضر محيطي';

  @override
  String get xlsxStyleRoseGold => 'ذهبي وردي';

  @override
  String get exportContactsDialog =>
      'سيحفظ NetBase ملف Excel (.xlsx) في:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nيحتوي الملف على ورقتي Contacts و Tags.';

  @override
  String get importContactsDialog =>
      'استورد أحدث ملف Excel (.xlsx) من مجلد NetBase المحلي.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nيمكنك أيضًا اختيار ملف XLSX محدد يدويًا.';

  @override
  String get exportingContacts => 'جارٍ تصدير جهات الاتصال...';

  @override
  String get importingContacts => 'جارٍ استيراد جهات الاتصال...';

  @override
  String contactsExportedTo(Object path) {
    return 'تم تصدير جهات الاتصال إلى $path';
  }

  @override
  String exportFailed(Object error) {
    return 'فشل التصدير: $error';
  }

  @override
  String importFailed(Object error) {
    return 'فشل الاستيراد: $error';
  }

  @override
  String get importResults => 'نتائج الاستيراد';

  @override
  String totalContactsProcessed(int count) {
    return 'إجمالي جهات الاتصال التي تمت معالجتها: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'تم الاستيراد بنجاح: $count';
  }

  @override
  String errors(int count) {
    return 'الأخطاء: $count';
  }

  @override
  String get errorDetails => 'تفاصيل الخطأ:';

  @override
  String andMoreErrors(int count) {
    return '... و$count أخطاء أخرى';
  }

  @override
  String importCompleted(int success, int total) {
    return 'اكتمل الاستيراد: تم استيراد $success/$total من جهات الاتصال';
  }
}
