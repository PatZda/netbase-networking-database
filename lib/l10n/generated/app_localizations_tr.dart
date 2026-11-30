// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Ana sayfa';

  @override
  String get addContact => 'Kişi ekle';

  @override
  String get editContact => 'Kişiyi düzenle';

  @override
  String get tags => 'Etiketler';

  @override
  String get settings => 'Ayarlar';

  @override
  String get appearance => 'Görünüm';

  @override
  String get language => 'Dil';

  @override
  String get systemDefault => 'Sistem varsayılanı';

  @override
  String get followsDeviceLanguage => 'Cihaz dilini kullanır';

  @override
  String get darkMode => 'Koyu mod';

  @override
  String get enabled => 'Açık';

  @override
  String get disabled => 'Kapalı';

  @override
  String get xlsxExportStyle => 'XLSX dışa aktarma stili';

  @override
  String get premiumAppearance => 'Premium görünüm';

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
  String get connectGoogleDrive => 'Google Drive’a bağlan';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Yedek dosyası oluştur ve Otomatik Yedeklemeyi aç';

  @override
  String get googleDriveError => 'Google Drive hatası';

  @override
  String get googleDriveConnected => 'Google Drive bağlı';

  @override
  String get connectedAccount => 'Bağlı hesap';

  @override
  String get autoBackup => 'Otomatik Yedekleme';

  @override
  String get backupNow => 'Şimdi yedekle';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Geçerli XLSX dosyasını Google Drive’a kaydet';

  @override
  String get restoreFromGoogleDrive => 'Google Drive’dan geri yükle';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Google Drive’dan en yeni XLSX dosyasını içe aktar';

  @override
  String get disconnectGoogleDrive => 'Google Drive bağlantısını kes';

  @override
  String get turnsOffAutoBackup => 'Bu cihazda Otomatik Yedeklemeyi kapatır';

  @override
  String get lastDriveWarning => 'Son Drive uyarısı';

  @override
  String get dataManagement => 'Veri Yönetimi';

  @override
  String get exportContacts => 'Kişileri dışa aktar';

  @override
  String get importContacts => 'Kişileri içe aktar';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'XLSX dosyasını yerel NetBase klasörüne kaydet';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'NetBase klasöründen en yeni XLSX dosyasını içe aktar';

  @override
  String get statistics => 'İstatistikler';

  @override
  String get totalContacts => 'Toplam kişi';

  @override
  String get favoriteContacts => 'Favori kişiler';

  @override
  String get totalTags => 'Toplam etiket';

  @override
  String get about => 'Hakkında';

  @override
  String get appVersion => 'Uygulama sürümü';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Yardım ve Destek';

  @override
  String get privacyPolicyBody =>
      'NetBase Gizlilik Politikası\n\n1. Veri Toplama\nNetBase, kişi bilgilerinizi cihazınızda yerel olarak saklar. Kişisel verilerinizi toplamaz veya harici sunuculara iletmeyiz.\n\n2. Veri Saklama\nTüm kişi verileri SQLite veritabanı kullanılarak yerel olarak saklanır. İsteğe bağlı Google Drive yedeklemesi açık onayınızı gerektirir.\n\n3. İzinler\nUygulama, tam işlevsellik sağlamak için kişiler, depolama ve kamera izinleri isteyebilir.\n\n4. Üçüncü Taraf Hizmetleri\nGoogle Drive entegrasyonu isteğe bağlıdır ve Google’ın gizlilik politikasına tabidir.';

  @override
  String get helpAndSupportBody =>
      'NetBase Yardım\n\nBaşlarken:\n• İlk kişinizi eklemek için + düğmesine dokunun\n• Kişileri ilgi alanlarına veya gruplara göre düzenlemek için etiketleri kullanın\n• Bir kişiyi favori yapmak için sola kaydırın\n• Bir kişiyi silmek için sağa kaydırın\n\nÖzellikler:\n• Kişileri ad, e-posta veya telefona göre arayın\n• Kategori ve etiketlere göre filtreleyin\n• Koyu/açık tema desteği\n• Gizlilik için yerel veri saklama\n\nDaha fazla yardıma mı ihtiyacınız var?\npat.zdziabek@gmail.com adresinden bize ulaşın';

  @override
  String get cancel => 'İptal';

  @override
  String get ok => 'Tamam';

  @override
  String get delete => 'Sil';

  @override
  String get close => 'Kapat';

  @override
  String get edit => 'Düzenle';

  @override
  String get share => 'Paylaş';

  @override
  String get save => 'Kaydet';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get undo => 'Geri al';

  @override
  String get favorite => 'Favori';

  @override
  String get unfavorite => 'Favorilerden çıkar';

  @override
  String get chooseFile => 'Dosya seç';

  @override
  String get importLatest => 'En yeniyi içe aktar';

  @override
  String get export => 'Dışa aktar';

  @override
  String get import => 'İçe aktar';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi',
      one: '1 kişi',
      zero: '0 kişi',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Kişilerde ara...';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get showAllContacts => 'Tüm kişileri göster';

  @override
  String get showFavoritesOnly => 'Yalnızca favorileri göster';

  @override
  String get errorLoadingContacts => 'Kişiler yüklenirken hata oluştu';

  @override
  String get noContactsFound => 'Kişi bulunamadı';

  @override
  String get noContactsYet => 'Henüz kişi yok';

  @override
  String get tryAdjustingFilters => 'Filtreleri değiştirmeyi deneyin';

  @override
  String get addFirstContactToStart => 'Başlamak için ilk kişinizi ekleyin';

  @override
  String contactDeleted(Object name) {
    return '$name silindi';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name güncellendi',
        'false': '$name başarıyla eklendi',
        'other': '$name kaydedildi',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Kişi güncellenemedi: $error',
        'false': 'Kişi eklenemedi: $error',
        'other': 'Kişi kaydedilemedi: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Temel bilgiler';

  @override
  String get contactInformation => 'İletişim bilgileri';

  @override
  String get socialMedia => 'Sosyal medya';

  @override
  String get noSocialLinksAdded => 'Sosyal bağlantı eklenmedi';

  @override
  String get addSocialLink => 'Sosyal bağlantı ekle';

  @override
  String get editSocialLink => 'Sosyal bağlantıyı düzenle';

  @override
  String get platform => 'Platform';

  @override
  String get customPlatformName => 'Özel platform adı';

  @override
  String get profileUrl => 'Profil URL’si';

  @override
  String get urlCannotBeEmpty => 'URL boş olamaz';

  @override
  String get other => 'Diğer';

  @override
  String get workInformation => 'İş bilgileri';

  @override
  String get organization => 'Kuruluş';

  @override
  String get additionalInformation => 'Ek bilgiler';

  @override
  String get addToFavorites => 'Favorilere ekle';

  @override
  String get removeFromFavorites => 'Favorilerden çıkar';

  @override
  String get addedToFavorites => 'Favorilere eklendi';

  @override
  String get removedFromFavorites => 'Favorilerden çıkarıldı';

  @override
  String get copiedToClipboard => 'Panoya kopyalandı';

  @override
  String get contactCopiedToClipboard => 'Kişi panoya kopyalandı';

  @override
  String get firstName => 'Ad';

  @override
  String get lastName => 'Soyad';

  @override
  String get phone => 'Telefon';

  @override
  String get email => 'E-posta';

  @override
  String get address => 'Adres';

  @override
  String get website => 'Web sitesi';

  @override
  String get company => 'Şirket';

  @override
  String get jobTitle => 'Unvan';

  @override
  String get category => 'Kategori';

  @override
  String get categories => 'Kategoriler';

  @override
  String get notes => 'Notlar';

  @override
  String get saveContact => 'Kişiyi kaydet';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get savingContact => 'Kişi kaydediliyor...';

  @override
  String get savingChanges => 'Değişiklikler kaydediliyor...';

  @override
  String get firstNameRequired => 'Ad zorunludur';

  @override
  String get invalidEmail => 'Geçerli bir e-posta girin';

  @override
  String get invalidWebsite => 'Geçerli bir web sitesi girin';

  @override
  String get contactUpdated => 'Kişi güncellendi';

  @override
  String get contactSaved => 'Kişi kaydedildi';

  @override
  String get failedToSaveContact => 'Kişi kaydedilemedi';

  @override
  String get deleteContact => 'Kişiyi sil';

  @override
  String confirmDeleteContact(Object name) {
    return '$name adlı kişiyi silmek istediğinizden emin misiniz?';
  }

  @override
  String get searchTags => 'Etiketlerde ara...';

  @override
  String get createTag => 'Etiket oluştur';

  @override
  String get editTag => 'Etiketi düzenle';

  @override
  String get tagName => 'Etiket adı';

  @override
  String get enterTagName => 'Etiket adını girin';

  @override
  String get tagNameRequired => 'Etiket adı zorunludur';

  @override
  String get tagNameTooLong => 'Etiket adı en fazla 50 karakter olabilir';

  @override
  String get color => 'Renk';

  @override
  String get tagPreview => 'Etiket önizlemesi';

  @override
  String get update => 'Güncelle';

  @override
  String tagCreated(Object name) {
    return '\"$name\" etiketi oluşturuldu';
  }

  @override
  String tagUpdated(Object name) {
    return '\"$name\" etiketi güncellendi';
  }

  @override
  String tagDeleted(Object name) {
    return '\"$name\" etiketi silindi';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Etiket oluşturulamadı: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Etiket güncellenemedi: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Etiket silinemedi: $error';
  }

  @override
  String get deleteTag => 'Etiketi sil';

  @override
  String confirmDeleteTag(Object name) {
    return '\"$name\" etiketini silmek istediğinizden emin misiniz?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi',
      one: '1 kişi',
    );
    return 'Bu etiket $_temp0 tarafından kullanılıyor. Tüm kişilerden kaldırılacak.';
  }

  @override
  String get noTagsYet => 'Henüz etiket yok';

  @override
  String get noTagsFound => 'Etiket bulunamadı';

  @override
  String get createFirstTag =>
      'Kişileri düzenlemek için ilk etiketinizi oluşturun';

  @override
  String get tryDifferentSearch => 'Farklı bir arama terimi deneyin';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi',
      one: '1 kişi',
      zero: '0 kişi',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Etiket ara veya oluştur';

  @override
  String get selectedTags => 'Seçili etiketler';

  @override
  String get availableTags => 'Kullanılabilir etiketler';

  @override
  String createTagNamed(Object name) {
    return '\"$name\" oluştur';
  }

  @override
  String get categoryPersonal => 'Kişisel';

  @override
  String get categoryWork => 'İş';

  @override
  String get categoryFamily => 'Aile';

  @override
  String get categoryFriends => 'Arkadaşlar';

  @override
  String get categoryBusiness => 'İş dünyası';

  @override
  String get xlsxExportStylePremium => 'XLSX dışa aktarma stili (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Standart açık';

  @override
  String get xlsxStyleDarkMode => 'Koyu mod';

  @override
  String get xlsxStyleCorporateBlue => 'Kurumsal mavi';

  @override
  String get xlsxStyleEmeraldGreen => 'Zümrüt yeşili';

  @override
  String get xlsxStyleMidnightPurple => 'Gece moru';

  @override
  String get xlsxStyleOceanTeal => 'Okyanus teal';

  @override
  String get xlsxStyleRoseGold => 'Gül altını';

  @override
  String get exportContactsDialog =>
      'NetBase, Excel (.xlsx) dosyasını şuraya kaydeder:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nDosya Contacts ve Tags sayfalarını içerir.';

  @override
  String get importContactsDialog =>
      'Yerel NetBase klasöründen en yeni Excel (.xlsx) dosyasını içe aktarın.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nBelirli bir XLSX dosyasını manuel olarak da seçebilirsiniz.';

  @override
  String get exportingContacts => 'Kişiler dışa aktarılıyor...';

  @override
  String get importingContacts => 'Kişiler içe aktarılıyor...';

  @override
  String contactsExportedTo(Object path) {
    return 'Kişiler $path konumuna dışa aktarıldı';
  }

  @override
  String exportFailed(Object error) {
    return 'Dışa aktarma başarısız: $error';
  }

  @override
  String importFailed(Object error) {
    return 'İçe aktarma başarısız: $error';
  }

  @override
  String get importResults => 'İçe aktarma sonuçları';

  @override
  String totalContactsProcessed(int count) {
    return 'İşlenen toplam kişi: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Başarıyla içe aktarılan: $count';
  }

  @override
  String errors(int count) {
    return 'Hatalar: $count';
  }

  @override
  String get errorDetails => 'Hata ayrıntıları:';

  @override
  String andMoreErrors(int count) {
    return '... ve $count hata daha';
  }

  @override
  String importCompleted(int success, int total) {
    return 'İçe aktarma tamamlandı: $success/$total kişi içe aktarıldı';
  }
}
