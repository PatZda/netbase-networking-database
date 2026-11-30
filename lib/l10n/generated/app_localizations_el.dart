// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Αρχική';

  @override
  String get addContact => 'Προσθήκη επαφής';

  @override
  String get editContact => 'Επεξεργασία επαφής';

  @override
  String get tags => 'Ετικέτες';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get appearance => 'Εμφάνιση';

  @override
  String get language => 'Γλώσσα';

  @override
  String get systemDefault => 'Προεπιλογή συστήματος';

  @override
  String get followsDeviceLanguage => 'Χρησιμοποιεί τη γλώσσα της συσκευής';

  @override
  String get darkMode => 'Σκοτεινή λειτουργία';

  @override
  String get enabled => 'Ενεργό';

  @override
  String get disabled => 'Ανενεργό';

  @override
  String get xlsxExportStyle => 'Στυλ εξαγωγής XLSX';

  @override
  String get premiumAppearance => 'Premium εμφάνιση';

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
  String get connectGoogleDrive => 'Σύνδεση με Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Δημιουργία αρχείου αντιγράφου και ενεργοποίηση Αυτόματου αντιγράφου';

  @override
  String get googleDriveError => 'Σφάλμα Google Drive';

  @override
  String get googleDriveConnected => 'Το Google Drive συνδέθηκε';

  @override
  String get connectedAccount => 'Συνδεδεμένος λογαριασμός';

  @override
  String get autoBackup => 'Αυτόματο αντίγραφο';

  @override
  String get backupNow => 'Δημιουργία αντιγράφου τώρα';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Αποθήκευση του τρέχοντος XLSX στο Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Επαναφορά από Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Εισαγωγή του νεότερου XLSX από το Google Drive';

  @override
  String get disconnectGoogleDrive => 'Αποσύνδεση Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Απενεργοποιεί το Αυτόματο αντίγραφο σε αυτήν τη συσκευή';

  @override
  String get lastDriveWarning => 'Τελευταία προειδοποίηση Drive';

  @override
  String get dataManagement => 'Διαχείριση δεδομένων';

  @override
  String get exportContacts => 'Εξαγωγή επαφών';

  @override
  String get importContacts => 'Εισαγωγή επαφών';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Αποθήκευση XLSX στον τοπικό φάκελο NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Εισαγωγή του νεότερου XLSX από τον φάκελο NetBase';

  @override
  String get statistics => 'Στατιστικά';

  @override
  String get totalContacts => 'Σύνολο επαφών';

  @override
  String get favoriteContacts => 'Αγαπημένες επαφές';

  @override
  String get totalTags => 'Σύνολο ετικετών';

  @override
  String get about => 'Σχετικά';

  @override
  String get appVersion => 'Έκδοση εφαρμογής';

  @override
  String get privacyPolicy => 'Πολιτική απορρήτου';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Βοήθεια και υποστήριξη';

  @override
  String get privacyPolicyBody =>
      'Πολιτική απορρήτου NetBase\n\n1. Συλλογή δεδομένων\nΤο NetBase αποθηκεύει τα στοιχεία των επαφών σας τοπικά στη συσκευή σας. Δεν συλλέγουμε ούτε μεταδίδουμε τα προσωπικά σας δεδομένα σε εξωτερικούς διακομιστές.\n\n2. Αποθήκευση δεδομένων\nΌλα τα δεδομένα επαφών αποθηκεύονται τοπικά σε βάση δεδομένων SQLite. Το προαιρετικό αντίγραφο ασφαλείας στο Google Drive απαιτεί τη ρητή συγκατάθεσή σας.\n\n3. Δικαιώματα\nΗ εφαρμογή μπορεί να ζητήσει δικαιώματα για επαφές, αποθηκευτικό χώρο και κάμερα ώστε να παρέχει πλήρη λειτουργικότητα.\n\n4. Υπηρεσίες τρίτων\nΗ ενσωμάτωση με το Google Drive είναι προαιρετική και ακολουθεί την πολιτική απορρήτου της Google.';

  @override
  String get helpAndSupportBody =>
      'Βοήθεια NetBase\n\nΞεκινώντας:\n• Πατήστε το κουμπί + για να προσθέσετε την πρώτη σας επαφή\n• Χρησιμοποιήστε ετικέτες για να οργανώσετε επαφές ανά ενδιαφέροντα ή ομάδες\n• Σύρετε μια επαφή αριστερά για να τη σημάνετε ως αγαπημένη\n• Σύρετε μια επαφή δεξιά για να τη διαγράψετε\n\nΛειτουργίες:\n• Αναζήτηση επαφών με όνομα, email ή τηλέφωνο\n• Φιλτράρισμα ανά κατηγορίες και ετικέτες\n• Υποστήριξη σκοτεινού/φωτεινού θέματος\n• Τοπική αποθήκευση δεδομένων για ιδιωτικότητα\n\nΧρειάζεστε περισσότερη βοήθεια;\nΕπικοινωνήστε μαζί μας στο pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get share => 'Κοινή χρήση';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get retry => 'Δοκιμή ξανά';

  @override
  String get undo => 'Αναίρεση';

  @override
  String get favorite => 'Αγαπημένο';

  @override
  String get unfavorite => 'Αφαίρεση από αγαπημένα';

  @override
  String get chooseFile => 'Επιλογή αρχείου';

  @override
  String get importLatest => 'Εισαγωγή νεότερου';

  @override
  String get export => 'Εξαγωγή';

  @override
  String get import => 'Εισαγωγή';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επαφές',
      one: '1 επαφή',
      zero: '0 επαφές',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Αναζήτηση επαφών...';

  @override
  String get clearSearch => 'Εκκαθάριση αναζήτησης';

  @override
  String get showAllContacts => 'Εμφάνιση όλων των επαφών';

  @override
  String get showFavoritesOnly => 'Εμφάνιση μόνο αγαπημένων';

  @override
  String get errorLoadingContacts => 'Σφάλμα φόρτωσης επαφών';

  @override
  String get noContactsFound => 'Δεν βρέθηκαν επαφές';

  @override
  String get noContactsYet => 'Δεν υπάρχουν ακόμα επαφές';

  @override
  String get tryAdjustingFilters => 'Δοκιμάστε να αλλάξετε τα φίλτρα';

  @override
  String get addFirstContactToStart =>
      'Προσθέστε την πρώτη σας επαφή για να ξεκινήσετε';

  @override
  String contactDeleted(Object name) {
    return 'Το $name διαγράφηκε';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Το $name ενημερώθηκε',
        'false': 'Το $name προστέθηκε με επιτυχία',
        'other': 'Το $name αποθηκεύτηκε',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Δεν ήταν δυνατή η ενημέρωση της επαφής: $error',
        'false': 'Δεν ήταν δυνατή η προσθήκη της επαφής: $error',
        'other': 'Δεν ήταν δυνατή η αποθήκευση της επαφής: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Βασικές πληροφορίες';

  @override
  String get contactInformation => 'Στοιχεία επικοινωνίας';

  @override
  String get socialMedia => 'Κοινωνικά δίκτυα';

  @override
  String get noSocialLinksAdded => 'Δεν έχουν προστεθεί κοινωνικοί σύνδεσμοι';

  @override
  String get addSocialLink => 'Προσθήκη κοινωνικού συνδέσμου';

  @override
  String get editSocialLink => 'Επεξεργασία κοινωνικού συνδέσμου';

  @override
  String get platform => 'Πλατφόρμα';

  @override
  String get customPlatformName => 'Προσαρμοσμένο όνομα πλατφόρμας';

  @override
  String get profileUrl => 'URL προφίλ';

  @override
  String get urlCannotBeEmpty => 'Το URL δεν μπορεί να είναι κενό';

  @override
  String get other => 'Άλλο';

  @override
  String get workInformation => 'Πληροφορίες εργασίας';

  @override
  String get organization => 'Οργανισμός';

  @override
  String get additionalInformation => 'Πρόσθετες πληροφορίες';

  @override
  String get addToFavorites => 'Προσθήκη στα αγαπημένα';

  @override
  String get removeFromFavorites => 'Αφαίρεση από αγαπημένα';

  @override
  String get addedToFavorites => 'Προστέθηκε στα αγαπημένα';

  @override
  String get removedFromFavorites => 'Αφαιρέθηκε από αγαπημένα';

  @override
  String get copiedToClipboard => 'Αντιγράφηκε στο πρόχειρο';

  @override
  String get contactCopiedToClipboard => 'Η επαφή αντιγράφηκε στο πρόχειρο';

  @override
  String get firstName => 'Όνομα';

  @override
  String get lastName => 'Επώνυμο';

  @override
  String get phone => 'Τηλέφωνο';

  @override
  String get email => 'Email';

  @override
  String get address => 'Διεύθυνση';

  @override
  String get website => 'Ιστότοπος';

  @override
  String get company => 'Εταιρεία';

  @override
  String get jobTitle => 'Θέση εργασίας';

  @override
  String get category => 'Κατηγορία';

  @override
  String get categories => 'Κατηγορίες';

  @override
  String get notes => 'Σημειώσεις';

  @override
  String get saveContact => 'Αποθήκευση επαφής';

  @override
  String get saveChanges => 'Αποθήκευση αλλαγών';

  @override
  String get savingContact => 'Αποθήκευση επαφής...';

  @override
  String get savingChanges => 'Αποθήκευση αλλαγών...';

  @override
  String get firstNameRequired => 'Το όνομα είναι υποχρεωτικό';

  @override
  String get invalidEmail => 'Εισαγάγετε έγκυρο email';

  @override
  String get invalidWebsite => 'Εισαγάγετε έγκυρο ιστότοπο';

  @override
  String get contactUpdated => 'Η επαφή ενημερώθηκε';

  @override
  String get contactSaved => 'Η επαφή αποθηκεύτηκε';

  @override
  String get failedToSaveContact => 'Δεν ήταν δυνατή η αποθήκευση της επαφής';

  @override
  String get deleteContact => 'Διαγραφή επαφής';

  @override
  String confirmDeleteContact(Object name) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε το $name;';
  }

  @override
  String get searchTags => 'Αναζήτηση ετικετών...';

  @override
  String get createTag => 'Δημιουργία ετικέτας';

  @override
  String get editTag => 'Επεξεργασία ετικέτας';

  @override
  String get tagName => 'Όνομα ετικέτας';

  @override
  String get enterTagName => 'Εισαγάγετε όνομα ετικέτας';

  @override
  String get tagNameRequired => 'Το όνομα ετικέτας είναι υποχρεωτικό';

  @override
  String get tagNameTooLong =>
      'Το όνομα ετικέτας πρέπει να έχει έως 50 χαρακτήρες';

  @override
  String get color => 'Χρώμα';

  @override
  String get tagPreview => 'Προεπισκόπηση ετικέτας';

  @override
  String get update => 'Ενημέρωση';

  @override
  String tagCreated(Object name) {
    return 'Η ετικέτα \"$name\" δημιουργήθηκε';
  }

  @override
  String tagUpdated(Object name) {
    return 'Η ετικέτα \"$name\" ενημερώθηκε';
  }

  @override
  String tagDeleted(Object name) {
    return 'Η ετικέτα \"$name\" διαγράφηκε';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Δεν ήταν δυνατή η δημιουργία ετικέτας: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Δεν ήταν δυνατή η ενημέρωση ετικέτας: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Δεν ήταν δυνατή η διαγραφή ετικέτας: $error';
  }

  @override
  String get deleteTag => 'Διαγραφή ετικέτας';

  @override
  String confirmDeleteTag(Object name) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε την ετικέτα \"$name\";';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επαφές',
      one: '1 επαφή',
    );
    return 'Αυτή η ετικέτα χρησιμοποιείται από $_temp0. Θα αφαιρεθεί από όλες τις επαφές.';
  }

  @override
  String get noTagsYet => 'Δεν υπάρχουν ακόμα ετικέτες';

  @override
  String get noTagsFound => 'Δεν βρέθηκαν ετικέτες';

  @override
  String get createFirstTag =>
      'Δημιουργήστε την πρώτη σας ετικέτα για να οργανώσετε επαφές';

  @override
  String get tryDifferentSearch => 'Δοκιμάστε διαφορετικό όρο αναζήτησης';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επαφές',
      one: '1 επαφή',
      zero: '0 επαφές',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Αναζήτηση ή δημιουργία ετικετών';

  @override
  String get selectedTags => 'Επιλεγμένες ετικέτες';

  @override
  String get availableTags => 'Διαθέσιμες ετικέτες';

  @override
  String createTagNamed(Object name) {
    return 'Δημιουργία \"$name\"';
  }

  @override
  String get categoryPersonal => 'Προσωπικά';

  @override
  String get categoryWork => 'Εργασία';

  @override
  String get categoryFamily => 'Οικογένεια';

  @override
  String get categoryFriends => 'Φίλοι';

  @override
  String get categoryBusiness => 'Επιχείρηση';

  @override
  String get xlsxExportStylePremium => 'Στυλ εξαγωγής XLSX (Premium)';

  @override
  String get xlsxStyleStandardLight => 'Τυπικό φωτεινό';

  @override
  String get xlsxStyleDarkMode => 'Σκοτεινή λειτουργία';

  @override
  String get xlsxStyleCorporateBlue => 'Εταιρικό μπλε';

  @override
  String get xlsxStyleEmeraldGreen => 'Σμαραγδί';

  @override
  String get xlsxStyleMidnightPurple => 'Μεσονύχτιο μωβ';

  @override
  String get xlsxStyleOceanTeal => 'Ωκεάνιο πετρόλ';

  @override
  String get xlsxStyleRoseGold => 'Ροζ χρυσό';

  @override
  String get exportContactsDialog =>
      'Το NetBase θα αποθηκεύσει ένα αρχείο Excel (.xlsx) σε:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nΤο αρχείο περιέχει τα φύλλα Contacts και Tags.';

  @override
  String get importContactsDialog =>
      'Εισαγάγετε το νεότερο αρχείο Excel (.xlsx) από τον τοπικό φάκελο NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nΜπορείτε επίσης να επιλέξετε χειροκίνητα ένα συγκεκριμένο αρχείο XLSX.';

  @override
  String get exportingContacts => 'Εξαγωγή επαφών...';

  @override
  String get importingContacts => 'Εισαγωγή επαφών...';

  @override
  String contactsExportedTo(Object path) {
    return 'Οι επαφές εξήχθησαν στο $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Η εξαγωγή απέτυχε: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Η εισαγωγή απέτυχε: $error';
  }

  @override
  String get importResults => 'Αποτελέσματα εισαγωγής';

  @override
  String totalContactsProcessed(int count) {
    return 'Σύνολο επαφών που επεξεργάστηκαν: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Εισήχθησαν με επιτυχία: $count';
  }

  @override
  String errors(int count) {
    return 'Σφάλματα: $count';
  }

  @override
  String get errorDetails => 'Λεπτομέρειες σφάλματος:';

  @override
  String andMoreErrors(int count) {
    return '... και $count ακόμα σφάλματα';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Η εισαγωγή ολοκληρώθηκε: εισήχθησαν $success/$total επαφές';
  }
}
