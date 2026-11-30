// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'होम';

  @override
  String get addContact => 'संपर्क जोड़ें';

  @override
  String get editContact => 'संपर्क संपादित करें';

  @override
  String get tags => 'टैग';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get appearance => 'दिखावट';

  @override
  String get language => 'भाषा';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get followsDeviceLanguage => 'आपके डिवाइस की भाषा का उपयोग करता है';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get enabled => 'चालू';

  @override
  String get disabled => 'बंद';

  @override
  String get xlsxExportStyle => 'XLSX एक्सपोर्ट शैली';

  @override
  String get premiumAppearance => 'प्रीमियम दिखावट';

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
  String get connectGoogleDrive => 'Google Drive से कनेक्ट करें';

  @override
  String get createBackupAndEnableAutoBackup =>
      'बैकअप फ़ाइल बनाएं और ऑटो बैकअप चालू करें';

  @override
  String get googleDriveError => 'Google Drive त्रुटि';

  @override
  String get googleDriveConnected => 'Google Drive कनेक्ट है';

  @override
  String get connectedAccount => 'कनेक्ट किया गया खाता';

  @override
  String get autoBackup => 'ऑटो बैकअप';

  @override
  String get backupNow => 'अभी बैकअप लें';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'मौजूदा XLSX को Google Drive में सेव करें';

  @override
  String get restoreFromGoogleDrive => 'Google Drive से रीस्टोर करें';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Google Drive से नवीनतम XLSX इम्पोर्ट करें';

  @override
  String get disconnectGoogleDrive => 'Google Drive डिसकनेक्ट करें';

  @override
  String get turnsOffAutoBackup => 'इस डिवाइस पर ऑटो बैकअप बंद करता है';

  @override
  String get lastDriveWarning => 'पिछली Drive चेतावनी';

  @override
  String get dataManagement => 'डेटा प्रबंधन';

  @override
  String get exportContacts => 'संपर्क एक्सपोर्ट करें';

  @override
  String get importContacts => 'संपर्क इम्पोर्ट करें';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'XLSX को स्थानीय NetBase फ़ोल्डर में सेव करें';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'NetBase फ़ोल्डर से नवीनतम XLSX इम्पोर्ट करें';

  @override
  String get statistics => 'आंकड़े';

  @override
  String get totalContacts => 'कुल संपर्क';

  @override
  String get favoriteContacts => 'पसंदीदा संपर्क';

  @override
  String get totalTags => 'कुल टैग';

  @override
  String get about => 'ऐप के बारे में';

  @override
  String get appVersion => 'ऐप संस्करण';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'सहायता और समर्थन';

  @override
  String get privacyPolicyBody =>
      'NetBase गोपनीयता नीति\n\n1. डेटा संग्रह\nNetBase आपकी संपर्क जानकारी को आपके डिवाइस पर स्थानीय रूप से सेव करता है। हम आपका व्यक्तिगत डेटा न तो एकत्र करते हैं और न ही बाहरी सर्वरों पर भेजते हैं।\n\n2. डेटा संग्रहण\nसभी संपर्क डेटा SQLite डेटाबेस का उपयोग करके स्थानीय रूप से सेव किया जाता है। वैकल्पिक Google Drive बैकअप के लिए आपकी स्पष्ट सहमति आवश्यक है।\n\n3. अनुमतियां\nऐप पूरी कार्यक्षमता देने के लिए संपर्क, स्टोरेज और कैमरा की अनुमतियां मांग सकता है।\n\n4. तृतीय-पक्ष सेवाएं\nGoogle Drive एकीकरण वैकल्पिक है और Google की गोपनीयता नीति का पालन करता है।';

  @override
  String get helpAndSupportBody =>
      'NetBase सहायता\n\nशुरू करना:\n• अपना पहला संपर्क जोड़ने के लिए + बटन पर टैप करें\n• रुचियों या समूहों के अनुसार संपर्क व्यवस्थित करने के लिए टैग का उपयोग करें\n• किसी संपर्क को पसंदीदा बनाने के लिए बाईं ओर स्वाइप करें\n• संपर्क हटाने के लिए दाईं ओर स्वाइप करें\n\nसुविधाएं:\n• नाम, ईमेल या फोन से संपर्क खोजें\n• श्रेणियों और टैग के आधार पर फ़िल्टर करें\n• डार्क/लाइट थीम समर्थन\n• गोपनीयता के लिए स्थानीय डेटा संग्रहण\n\nऔर सहायता चाहिए?\npat.zdziabek@gmail.com पर संपर्क करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get delete => 'हटाएं';

  @override
  String get close => 'बंद करें';

  @override
  String get edit => 'संपादित करें';

  @override
  String get share => 'शेयर करें';

  @override
  String get save => 'सेव करें';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get favorite => 'पसंदीदा';

  @override
  String get unfavorite => 'पसंदीदा से हटाएं';

  @override
  String get chooseFile => 'फ़ाइल चुनें';

  @override
  String get importLatest => 'नवीनतम इम्पोर्ट करें';

  @override
  String get export => 'एक्सपोर्ट';

  @override
  String get import => 'इम्पोर्ट';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संपर्क',
      one: '1 संपर्क',
      zero: '0 संपर्क',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'संपर्क खोजें...';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get showAllContacts => 'सभी संपर्क दिखाएं';

  @override
  String get showFavoritesOnly => 'सिर्फ पसंदीदा दिखाएं';

  @override
  String get errorLoadingContacts => 'संपर्क लोड करने में त्रुटि';

  @override
  String get noContactsFound => 'कोई संपर्क नहीं मिला';

  @override
  String get noContactsYet => 'अभी कोई संपर्क नहीं है';

  @override
  String get tryAdjustingFilters => 'फ़िल्टर बदलकर देखें';

  @override
  String get addFirstContactToStart =>
      'शुरू करने के लिए अपना पहला संपर्क जोड़ें';

  @override
  String contactDeleted(Object name) {
    return '$name हटाया गया';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name अपडेट किया गया',
        'false': '$name सफलतापूर्वक जोड़ा गया',
        'other': '$name सेव किया गया',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'संपर्क अपडेट नहीं हो सका: $error',
        'false': 'संपर्क जोड़ा नहीं जा सका: $error',
        'other': 'संपर्क सेव नहीं हो सका: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'मूल जानकारी';

  @override
  String get contactInformation => 'संपर्क जानकारी';

  @override
  String get socialMedia => 'सोशल मीडिया';

  @override
  String get noSocialLinksAdded => 'कोई सोशल लिंक नहीं जोड़ा गया';

  @override
  String get addSocialLink => 'सोशल लिंक जोड़ें';

  @override
  String get editSocialLink => 'सोशल लिंक संपादित करें';

  @override
  String get platform => 'प्लैटफ़ॉर्म';

  @override
  String get customPlatformName => 'कस्टम प्लैटफ़ॉर्म नाम';

  @override
  String get profileUrl => 'प्रोफ़ाइल URL';

  @override
  String get urlCannotBeEmpty => 'URL खाली नहीं हो सकता';

  @override
  String get other => 'अन्य';

  @override
  String get workInformation => 'कार्य जानकारी';

  @override
  String get organization => 'संगठन';

  @override
  String get additionalInformation => 'अतिरिक्त जानकारी';

  @override
  String get addToFavorites => 'पसंदीदा में जोड़ें';

  @override
  String get removeFromFavorites => 'पसंदीदा से हटाएं';

  @override
  String get addedToFavorites => 'पसंदीदा में जोड़ा गया';

  @override
  String get removedFromFavorites => 'पसंदीदा से हटाया गया';

  @override
  String get copiedToClipboard => 'क्लिपबोर्ड में कॉपी किया गया';

  @override
  String get contactCopiedToClipboard => 'संपर्क क्लिपबोर्ड में कॉपी किया गया';

  @override
  String get firstName => 'पहला नाम';

  @override
  String get lastName => 'अंतिम नाम';

  @override
  String get phone => 'फोन';

  @override
  String get email => 'ईमेल';

  @override
  String get address => 'पता';

  @override
  String get website => 'वेबसाइट';

  @override
  String get company => 'कंपनी';

  @override
  String get jobTitle => 'पद';

  @override
  String get category => 'श्रेणी';

  @override
  String get categories => 'श्रेणियां';

  @override
  String get notes => 'नोट्स';

  @override
  String get saveContact => 'संपर्क सेव करें';

  @override
  String get saveChanges => 'बदलाव सेव करें';

  @override
  String get savingContact => 'संपर्क सेव हो रहा है...';

  @override
  String get savingChanges => 'बदलाव सेव हो रहे हैं...';

  @override
  String get firstNameRequired => 'पहला नाम आवश्यक है';

  @override
  String get invalidEmail => 'कृपया मान्य ईमेल दर्ज करें';

  @override
  String get invalidWebsite => 'कृपया मान्य वेबसाइट दर्ज करें';

  @override
  String get contactUpdated => 'संपर्क अपडेट किया गया';

  @override
  String get contactSaved => 'संपर्क सेव किया गया';

  @override
  String get failedToSaveContact => 'संपर्क सेव नहीं हो सका';

  @override
  String get deleteContact => 'संपर्क हटाएं';

  @override
  String confirmDeleteContact(Object name) {
    return 'क्या आप वाकई $name को हटाना चाहते हैं?';
  }

  @override
  String get searchTags => 'टैग खोजें...';

  @override
  String get createTag => 'टैग बनाएं';

  @override
  String get editTag => 'टैग संपादित करें';

  @override
  String get tagName => 'टैग नाम';

  @override
  String get enterTagName => 'टैग नाम दर्ज करें';

  @override
  String get tagNameRequired => 'टैग नाम आवश्यक है';

  @override
  String get tagNameTooLong => 'टैग नाम 50 अक्षरों या उससे कम का होना चाहिए';

  @override
  String get color => 'रंग';

  @override
  String get tagPreview => 'टैग पूर्वावलोकन';

  @override
  String get update => 'अपडेट करें';

  @override
  String tagCreated(Object name) {
    return 'टैग \"$name\" बनाया गया';
  }

  @override
  String tagUpdated(Object name) {
    return 'टैग \"$name\" अपडेट किया गया';
  }

  @override
  String tagDeleted(Object name) {
    return 'टैग \"$name\" हटाया गया';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'टैग बनाया नहीं जा सका: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'टैग अपडेट नहीं हो सका: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'टैग हटाया नहीं जा सका: $error';
  }

  @override
  String get deleteTag => 'टैग हटाएं';

  @override
  String confirmDeleteTag(Object name) {
    return 'क्या आप वाकई \"$name\" को हटाना चाहते हैं?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संपर्क',
      one: '1 संपर्क',
    );
    return 'यह टैग $_temp0 में उपयोग हो रहा है। इसे सभी संपर्कों से हटा दिया जाएगा।';
  }

  @override
  String get noTagsYet => 'अभी कोई टैग नहीं है';

  @override
  String get noTagsFound => 'कोई टैग नहीं मिला';

  @override
  String get createFirstTag =>
      'संपर्क व्यवस्थित करने के लिए अपना पहला टैग बनाएं';

  @override
  String get tryDifferentSearch => 'कोई दूसरा खोज शब्द आज़माएं';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संपर्क',
      one: '1 संपर्क',
      zero: '0 संपर्क',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'टैग खोजें या बनाएं';

  @override
  String get selectedTags => 'चुने गए टैग';

  @override
  String get availableTags => 'उपलब्ध टैग';

  @override
  String createTagNamed(Object name) {
    return '\"$name\" बनाएं';
  }

  @override
  String get categoryPersonal => 'व्यक्तिगत';

  @override
  String get categoryWork => 'काम';

  @override
  String get categoryFamily => 'परिवार';

  @override
  String get categoryFriends => 'दोस्त';

  @override
  String get categoryBusiness => 'व्यवसाय';

  @override
  String get xlsxExportStylePremium => 'XLSX एक्सपोर्ट शैली (प्रीमियम)';

  @override
  String get xlsxStyleStandardLight => 'मानक लाइट';

  @override
  String get xlsxStyleDarkMode => 'डार्क मोड';

  @override
  String get xlsxStyleCorporateBlue => 'कॉर्पोरेट ब्लू';

  @override
  String get xlsxStyleEmeraldGreen => 'एमराल्ड ग्रीन';

  @override
  String get xlsxStyleMidnightPurple => 'मिडनाइट पर्पल';

  @override
  String get xlsxStyleOceanTeal => 'ओशन टील';

  @override
  String get xlsxStyleRoseGold => 'रोज़ गोल्ड';

  @override
  String get exportContactsDialog =>
      'NetBase Excel (.xlsx) फ़ाइल को यहां सेव करेगा:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nफ़ाइल में Contacts और Tags शीट शामिल होंगी।';

  @override
  String get importContactsDialog =>
      'स्थानीय NetBase फ़ोल्डर से नवीनतम Excel (.xlsx) फ़ाइल इम्पोर्ट करें।\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nआप किसी खास XLSX फ़ाइल को मैन्युअल रूप से भी चुन सकते हैं।';

  @override
  String get exportingContacts => 'संपर्क एक्सपोर्ट हो रहे हैं...';

  @override
  String get importingContacts => 'संपर्क इम्पोर्ट हो रहे हैं...';

  @override
  String contactsExportedTo(Object path) {
    return 'संपर्क $path में एक्सपोर्ट किए गए';
  }

  @override
  String exportFailed(Object error) {
    return 'एक्सपोर्ट विफल: $error';
  }

  @override
  String importFailed(Object error) {
    return 'इम्पोर्ट विफल: $error';
  }

  @override
  String get importResults => 'इम्पोर्ट परिणाम';

  @override
  String totalContactsProcessed(int count) {
    return 'प्रोसेस किए गए कुल संपर्क: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'सफलतापूर्वक इम्पोर्ट हुए: $count';
  }

  @override
  String errors(int count) {
    return 'त्रुटियां: $count';
  }

  @override
  String get errorDetails => 'त्रुटि विवरण:';

  @override
  String andMoreErrors(int count) {
    return '... और $count त्रुटियां';
  }

  @override
  String importCompleted(int success, int total) {
    return 'इम्पोर्ट पूरा हुआ: $success/$total संपर्क इम्पोर्ट हुए';
  }
}
