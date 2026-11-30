// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Accueil';

  @override
  String get addContact => 'Ajouter un contact';

  @override
  String get editContact => 'Modifier le contact';

  @override
  String get tags => 'Étiquettes';

  @override
  String get settings => 'Paramètres';

  @override
  String get appearance => 'Apparence';

  @override
  String get language => 'Langue';

  @override
  String get systemDefault => 'Langue du système';

  @override
  String get followsDeviceLanguage => 'Utilise la langue de votre appareil';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get enabled => 'Activé';

  @override
  String get disabled => 'Désactivé';

  @override
  String get xlsxExportStyle => 'Style d’export XLSX';

  @override
  String get premiumAppearance => 'Apparence premium';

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
  String get connectGoogleDrive => 'Connecter Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Créer une sauvegarde et activer la sauvegarde automatique';

  @override
  String get googleDriveError => 'Erreur Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive connecté';

  @override
  String get connectedAccount => 'Compte connecté';

  @override
  String get autoBackup => 'Sauvegarde automatique';

  @override
  String get backupNow => 'Sauvegarder maintenant';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Enregistrer le XLSX actuel dans Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Restaurer depuis Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importer le dernier XLSX depuis Google Drive';

  @override
  String get disconnectGoogleDrive => 'Déconnecter Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Désactive la sauvegarde automatique sur cet appareil';

  @override
  String get lastDriveWarning => 'Dernier avertissement Drive';

  @override
  String get dataManagement => 'Gestion des données';

  @override
  String get exportContacts => 'Exporter les contacts';

  @override
  String get importContacts => 'Importer des contacts';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Enregistrer le XLSX dans le dossier local NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importer le dernier XLSX depuis le dossier NetBase';

  @override
  String get statistics => 'Statistiques';

  @override
  String get totalContacts => 'Total des contacts';

  @override
  String get favoriteContacts => 'Contacts favoris';

  @override
  String get totalTags => 'Total des étiquettes';

  @override
  String get about => 'À propos';

  @override
  String get appVersion => 'Version de l’app';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Aide et support';

  @override
  String get privacyPolicyBody =>
      'Politique de confidentialité de NetBase\n\n1. Collecte des données\nNetBase stocke les informations de vos contacts localement sur votre appareil. Nous ne collectons pas et ne transmettons pas vos données personnelles à des serveurs externes.\n\n2. Stockage des données\nToutes les données de contact sont stockées localement dans une base SQLite. La sauvegarde optionnelle sur Google Drive nécessite votre consentement explicite.\n\n3. Autorisations\nL’app peut demander des autorisations pour les contacts, le stockage et l’appareil photo afin de fournir toutes les fonctionnalités.\n\n4. Services tiers\nL’intégration Google Drive est optionnelle et suit la politique de confidentialité de Google.';

  @override
  String get helpAndSupportBody =>
      'Aide NetBase\n\nBien démarrer :\n• Touchez le bouton + pour ajouter votre premier contact\n• Utilisez les étiquettes pour organiser les contacts par centres d’intérêt ou par groupes\n• Balayez un contact vers la gauche pour le marquer comme favori\n• Balayez un contact vers la droite pour le supprimer\n\nFonctionnalités :\n• Rechercher des contacts par nom, e-mail ou téléphone\n• Filtrer par catégories et étiquettes\n• Prise en charge des thèmes sombre et clair\n• Stockage local des données pour préserver la confidentialité\n\nBesoin d’aide supplémentaire ?\nContactez-nous à pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Annuler';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Supprimer';

  @override
  String get close => 'Fermer';

  @override
  String get edit => 'Modifier';

  @override
  String get share => 'Partager';

  @override
  String get save => 'Enregistrer';

  @override
  String get retry => 'Réessayer';

  @override
  String get undo => 'Annuler';

  @override
  String get favorite => 'Favori';

  @override
  String get unfavorite => 'Retirer des favoris';

  @override
  String get chooseFile => 'Choisir un fichier';

  @override
  String get importLatest => 'Importer le dernier';

  @override
  String get export => 'Exporter';

  @override
  String get import => 'Importer';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
      zero: '0 contact',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Rechercher des contacts...';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get showAllContacts => 'Afficher tous les contacts';

  @override
  String get showFavoritesOnly => 'Afficher uniquement les favoris';

  @override
  String get errorLoadingContacts => 'Erreur lors du chargement des contacts';

  @override
  String get noContactsFound => 'Aucun contact trouvé';

  @override
  String get noContactsYet => 'Aucun contact pour le moment';

  @override
  String get tryAdjustingFilters => 'Essayez d’ajuster vos filtres';

  @override
  String get addFirstContactToStart =>
      'Ajoutez votre premier contact pour commencer';

  @override
  String contactDeleted(Object name) {
    return '$name supprimé';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name mis à jour',
        'false': '$name ajouté avec succès',
        'other': '$name enregistré',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Impossible de mettre à jour le contact : $error',
        'false': 'Impossible d’ajouter le contact : $error',
        'other': 'Impossible d’enregistrer le contact : $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Informations de base';

  @override
  String get contactInformation => 'Coordonnées';

  @override
  String get socialMedia => 'Réseaux sociaux';

  @override
  String get noSocialLinksAdded => 'Aucun lien social ajouté';

  @override
  String get addSocialLink => 'Ajouter un lien social';

  @override
  String get editSocialLink => 'Modifier le lien social';

  @override
  String get platform => 'Plateforme';

  @override
  String get customPlatformName => 'Nom personnalisé de la plateforme';

  @override
  String get profileUrl => 'URL du profil';

  @override
  String get urlCannotBeEmpty => 'L’URL ne peut pas être vide';

  @override
  String get other => 'Autre';

  @override
  String get workInformation => 'Informations professionnelles';

  @override
  String get organization => 'Organisation';

  @override
  String get additionalInformation => 'Informations supplémentaires';

  @override
  String get addToFavorites => 'Ajouter aux favoris';

  @override
  String get removeFromFavorites => 'Retirer des favoris';

  @override
  String get addedToFavorites => 'Ajouté aux favoris';

  @override
  String get removedFromFavorites => 'Retiré des favoris';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get contactCopiedToClipboard => 'Contact copié dans le presse-papiers';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get phone => 'Téléphone';

  @override
  String get email => 'E-mail';

  @override
  String get address => 'Adresse';

  @override
  String get website => 'Site web';

  @override
  String get company => 'Entreprise';

  @override
  String get jobTitle => 'Poste';

  @override
  String get category => 'Catégorie';

  @override
  String get categories => 'Catégories';

  @override
  String get notes => 'Notes';

  @override
  String get saveContact => 'Enregistrer le contact';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get savingContact => 'Enregistrement du contact...';

  @override
  String get savingChanges => 'Enregistrement des modifications...';

  @override
  String get firstNameRequired => 'Le prénom est obligatoire';

  @override
  String get invalidEmail => 'Veuillez saisir une adresse e-mail valide';

  @override
  String get invalidWebsite => 'Veuillez saisir un site web valide';

  @override
  String get contactUpdated => 'Contact mis à jour';

  @override
  String get contactSaved => 'Contact enregistré';

  @override
  String get failedToSaveContact => 'Impossible d’enregistrer le contact';

  @override
  String get deleteContact => 'Supprimer le contact';

  @override
  String confirmDeleteContact(Object name) {
    return 'Voulez-vous vraiment supprimer $name ?';
  }

  @override
  String get searchTags => 'Rechercher des étiquettes...';

  @override
  String get createTag => 'Créer une étiquette';

  @override
  String get editTag => 'Modifier l’étiquette';

  @override
  String get tagName => 'Nom de l’étiquette';

  @override
  String get enterTagName => 'Saisir le nom de l’étiquette';

  @override
  String get tagNameRequired => 'Le nom de l’étiquette est obligatoire';

  @override
  String get tagNameTooLong =>
      'Le nom de l’étiquette doit contenir 50 caractères maximum';

  @override
  String get color => 'Couleur';

  @override
  String get tagPreview => 'Aperçu de l’étiquette';

  @override
  String get update => 'Mettre à jour';

  @override
  String tagCreated(Object name) {
    return 'Étiquette « $name » créée';
  }

  @override
  String tagUpdated(Object name) {
    return 'Étiquette « $name » mise à jour';
  }

  @override
  String tagDeleted(Object name) {
    return 'Étiquette « $name » supprimée';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Impossible de créer l’étiquette : $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Impossible de mettre à jour l’étiquette : $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Impossible de supprimer l’étiquette : $error';
  }

  @override
  String get deleteTag => 'Supprimer l’étiquette';

  @override
  String confirmDeleteTag(Object name) {
    return 'Voulez-vous vraiment supprimer « $name » ?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
    );
    return 'Cette étiquette est utilisée par $_temp0. Elle sera retirée de tous les contacts.';
  }

  @override
  String get noTagsYet => 'Aucune étiquette pour le moment';

  @override
  String get noTagsFound => 'Aucune étiquette trouvée';

  @override
  String get createFirstTag =>
      'Créez votre première étiquette pour organiser vos contacts';

  @override
  String get tryDifferentSearch => 'Essayez un autre terme de recherche';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
      zero: '0 contact',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Rechercher ou créer des étiquettes';

  @override
  String get selectedTags => 'Étiquettes sélectionnées';

  @override
  String get availableTags => 'Étiquettes disponibles';

  @override
  String createTagNamed(Object name) {
    return 'Créer « $name »';
  }

  @override
  String get categoryPersonal => 'Personnel';

  @override
  String get categoryWork => 'Travail';

  @override
  String get categoryFamily => 'Famille';

  @override
  String get categoryFriends => 'Amis';

  @override
  String get categoryBusiness => 'Professionnel';

  @override
  String get xlsxExportStylePremium => 'Style d’export XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Clair standard';

  @override
  String get xlsxStyleDarkMode => 'Mode sombre';

  @override
  String get xlsxStyleCorporateBlue => 'Bleu entreprise';

  @override
  String get xlsxStyleEmeraldGreen => 'Vert émeraude';

  @override
  String get xlsxStyleMidnightPurple => 'Violet nuit';

  @override
  String get xlsxStyleOceanTeal => 'Sarcelle océan';

  @override
  String get xlsxStyleRoseGold => 'Or rose';

  @override
  String get exportContactsDialog =>
      'NetBase enregistrera un fichier Excel (.xlsx) ici :\n\nAndroid : Downloads/NetBase\niPhone : Fichiers > Sur mon iPhone > NetBase > NetBase\n\nLe fichier contient les feuilles Contacts et Tags.';

  @override
  String get importContactsDialog =>
      'Importez le fichier Excel (.xlsx) le plus récent depuis le dossier local NetBase.\n\nAndroid : Downloads/NetBase\niPhone : Fichiers > Sur mon iPhone > NetBase > NetBase\n\nVous pouvez aussi choisir manuellement un fichier XLSX précis.';

  @override
  String get exportingContacts => 'Export des contacts...';

  @override
  String get importingContacts => 'Import des contacts...';

  @override
  String contactsExportedTo(Object path) {
    return 'Contacts exportés vers $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Échec de l’export : $error';
  }

  @override
  String importFailed(Object error) {
    return 'Échec de l’import : $error';
  }

  @override
  String get importResults => 'Résultats de l’import';

  @override
  String totalContactsProcessed(int count) {
    return 'Contacts traités : $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Importés avec succès : $count';
  }

  @override
  String errors(int count) {
    return 'Erreurs : $count';
  }

  @override
  String get errorDetails => 'Détails de l’erreur :';

  @override
  String andMoreErrors(int count) {
    return '... et $count autres erreurs';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Import terminé : $success/$total contacts importés';
  }
}
