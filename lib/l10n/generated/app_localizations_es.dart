// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Inicio';

  @override
  String get addContact => 'Añadir contacto';

  @override
  String get editContact => 'Editar contacto';

  @override
  String get tags => 'Etiquetas';

  @override
  String get settings => 'Ajustes';

  @override
  String get appearance => 'Apariencia';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Predeterminado del sistema';

  @override
  String get followsDeviceLanguage => 'Usa el idioma del dispositivo';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get enabled => 'Activado';

  @override
  String get disabled => 'Desactivado';

  @override
  String get xlsxExportStyle => 'Estilo de exportación XLSX';

  @override
  String get premiumAppearance => 'Apariencia premium';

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
  String get connectGoogleDrive => 'Conectar Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Crear copia de seguridad y activar copia automática';

  @override
  String get googleDriveError => 'Error de Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive conectado';

  @override
  String get connectedAccount => 'Cuenta conectada';

  @override
  String get autoBackup => 'Copia automática';

  @override
  String get backupNow => 'Crear copia ahora';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Guardar el XLSX actual en Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Restaurar desde Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importar el XLSX más reciente desde Google Drive';

  @override
  String get disconnectGoogleDrive => 'Desconectar Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Desactiva la copia automática en este dispositivo';

  @override
  String get lastDriveWarning => 'Último aviso de Drive';

  @override
  String get dataManagement => 'Gestión de datos';

  @override
  String get exportContacts => 'Exportar contactos';

  @override
  String get importContacts => 'Importar contactos';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Guardar XLSX en la carpeta local NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importar el XLSX más reciente de la carpeta NetBase';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get totalContacts => 'Contactos totales';

  @override
  String get favoriteContacts => 'Contactos favoritos';

  @override
  String get totalTags => 'Etiquetas totales';

  @override
  String get about => 'Acerca de';

  @override
  String get appVersion => 'Versión de la app';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Ayuda y soporte';

  @override
  String get privacyPolicyBody =>
      'Política de privacidad de NetBase\n\n1. Recopilación de datos\nNetBase guarda la información de tus contactos localmente en tu dispositivo. No recopilamos ni enviamos tus datos personales a servidores externos.\n\n2. Almacenamiento de datos\nTodos los datos de contacto se almacenan localmente en una base de datos SQLite. La copia de seguridad opcional en Google Drive requiere tu consentimiento explícito.\n\n3. Permisos\nLa app puede solicitar permisos para contactos, almacenamiento y cámara para ofrecer todas sus funciones.\n\n4. Servicios de terceros\nLa integración con Google Drive es opcional y se rige por la política de privacidad de Google.';

  @override
  String get helpAndSupportBody =>
      'Ayuda de NetBase\n\nPrimeros pasos:\n• Toca el botón + para añadir tu primer contacto\n• Usa etiquetas para organizar contactos por intereses o grupos\n• Desliza un contacto hacia la izquierda para marcarlo como favorito\n• Desliza un contacto hacia la derecha para eliminarlo\n\nFunciones:\n• Buscar contactos por nombre, correo electrónico o teléfono\n• Filtrar por categorías y etiquetas\n• Compatibilidad con tema oscuro y claro\n• Almacenamiento local de datos para mayor privacidad\n\n¿Necesitas más ayuda?\nEscríbenos a pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'Aceptar';

  @override
  String get delete => 'Eliminar';

  @override
  String get close => 'Cerrar';

  @override
  String get edit => 'Editar';

  @override
  String get share => 'Compartir';

  @override
  String get save => 'Guardar';

  @override
  String get retry => 'Reintentar';

  @override
  String get undo => 'Deshacer';

  @override
  String get favorite => 'Favorito';

  @override
  String get unfavorite => 'Quitar de favoritos';

  @override
  String get chooseFile => 'Elegir archivo';

  @override
  String get importLatest => 'Importar más reciente';

  @override
  String get export => 'Exportar';

  @override
  String get import => 'Importar';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos',
      one: '1 contacto',
      zero: '0 contactos',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Buscar contactos...';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get showAllContacts => 'Mostrar todos los contactos';

  @override
  String get showFavoritesOnly => 'Mostrar solo favoritos';

  @override
  String get errorLoadingContacts => 'Error al cargar los contactos';

  @override
  String get noContactsFound => 'No se encontraron contactos';

  @override
  String get noContactsYet => 'Aún no hay contactos';

  @override
  String get tryAdjustingFilters => 'Prueba a ajustar los filtros';

  @override
  String get addFirstContactToStart => 'Añade tu primer contacto para empezar';

  @override
  String contactDeleted(Object name) {
    return '$name eliminado';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name actualizado',
        'false': '$name añadido correctamente',
        'other': '$name guardado',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'No se pudo actualizar el contacto: $error',
        'false': 'No se pudo añadir el contacto: $error',
        'other': 'No se pudo guardar el contacto: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Información básica';

  @override
  String get contactInformation => 'Información de contacto';

  @override
  String get socialMedia => 'Redes sociales';

  @override
  String get noSocialLinksAdded => 'No se han añadido enlaces sociales';

  @override
  String get addSocialLink => 'Añadir enlace social';

  @override
  String get editSocialLink => 'Editar enlace social';

  @override
  String get platform => 'Plataforma';

  @override
  String get customPlatformName => 'Nombre personalizado de la plataforma';

  @override
  String get profileUrl => 'URL del perfil';

  @override
  String get urlCannotBeEmpty => 'La URL no puede estar vacía';

  @override
  String get other => 'Otra';

  @override
  String get workInformation => 'Información laboral';

  @override
  String get organization => 'Organización';

  @override
  String get additionalInformation => 'Información adicional';

  @override
  String get addToFavorites => 'Añadir a favoritos';

  @override
  String get removeFromFavorites => 'Quitar de favoritos';

  @override
  String get addedToFavorites => 'Añadido a favoritos';

  @override
  String get removedFromFavorites => 'Eliminado de favoritos';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get contactCopiedToClipboard => 'Contacto copiado al portapapeles';

  @override
  String get firstName => 'Nombre';

  @override
  String get lastName => 'Apellidos';

  @override
  String get phone => 'Teléfono';

  @override
  String get email => 'Correo electrónico';

  @override
  String get address => 'Dirección';

  @override
  String get website => 'Sitio web';

  @override
  String get company => 'Empresa';

  @override
  String get jobTitle => 'Cargo';

  @override
  String get category => 'Categoría';

  @override
  String get categories => 'Categorías';

  @override
  String get notes => 'Notas';

  @override
  String get saveContact => 'Guardar contacto';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get savingContact => 'Guardando contacto...';

  @override
  String get savingChanges => 'Guardando cambios...';

  @override
  String get firstNameRequired => 'El nombre es obligatorio';

  @override
  String get invalidEmail => 'Introduce un correo electrónico válido';

  @override
  String get invalidWebsite => 'Introduce un sitio web válido';

  @override
  String get contactUpdated => 'Contacto actualizado';

  @override
  String get contactSaved => 'Contacto guardado';

  @override
  String get failedToSaveContact => 'No se pudo guardar el contacto';

  @override
  String get deleteContact => 'Eliminar contacto';

  @override
  String confirmDeleteContact(Object name) {
    return '¿Seguro que quieres eliminar a $name?';
  }

  @override
  String get searchTags => 'Buscar etiquetas...';

  @override
  String get createTag => 'Crear etiqueta';

  @override
  String get editTag => 'Editar etiqueta';

  @override
  String get tagName => 'Nombre de la etiqueta';

  @override
  String get enterTagName => 'Introduce el nombre de la etiqueta';

  @override
  String get tagNameRequired => 'El nombre de la etiqueta es obligatorio';

  @override
  String get tagNameTooLong =>
      'El nombre de la etiqueta debe tener 50 caracteres o menos';

  @override
  String get color => 'Color';

  @override
  String get tagPreview => 'Vista previa de la etiqueta';

  @override
  String get update => 'Actualizar';

  @override
  String tagCreated(Object name) {
    return 'Etiqueta \"$name\" creada';
  }

  @override
  String tagUpdated(Object name) {
    return 'Etiqueta \"$name\" actualizada';
  }

  @override
  String tagDeleted(Object name) {
    return 'Etiqueta \"$name\" eliminada';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'No se pudo crear la etiqueta: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'No se pudo actualizar la etiqueta: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'No se pudo eliminar la etiqueta: $error';
  }

  @override
  String get deleteTag => 'Eliminar etiqueta';

  @override
  String confirmDeleteTag(Object name) {
    return '¿Seguro que quieres eliminar \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos',
      one: '1 contacto',
    );
    return 'Esta etiqueta se usa en $_temp0. Se eliminará de todos ellos.';
  }

  @override
  String get noTagsYet => 'Aún no hay etiquetas';

  @override
  String get noTagsFound => 'No se encontraron etiquetas';

  @override
  String get createFirstTag =>
      'Crea tu primera etiqueta para organizar contactos';

  @override
  String get tryDifferentSearch => 'Prueba con otro término de búsqueda';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos',
      one: '1 contacto',
      zero: '0 contactos',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Buscar o crear etiquetas';

  @override
  String get selectedTags => 'Etiquetas seleccionadas';

  @override
  String get availableTags => 'Etiquetas disponibles';

  @override
  String createTagNamed(Object name) {
    return 'Crear \"$name\"';
  }

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Trabajo';

  @override
  String get categoryFamily => 'Familia';

  @override
  String get categoryFriends => 'Amigos';

  @override
  String get categoryBusiness => 'Negocios';

  @override
  String get xlsxExportStylePremium => 'Estilo de exportación XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Claro estándar';

  @override
  String get xlsxStyleDarkMode => 'Modo oscuro';

  @override
  String get xlsxStyleCorporateBlue => 'Azul corporativo';

  @override
  String get xlsxStyleEmeraldGreen => 'Verde esmeralda';

  @override
  String get xlsxStyleMidnightPurple => 'Púrpura medianoche';

  @override
  String get xlsxStyleOceanTeal => 'Verde azulado océano';

  @override
  String get xlsxStyleRoseGold => 'Oro rosa';

  @override
  String get exportContactsDialog =>
      'NetBase guardará un archivo de Excel (.xlsx) en:\n\nAndroid: Downloads/NetBase\niPhone: Archivos > En mi iPhone > NetBase > NetBase\n\nEl archivo contiene las hojas Contacts y Tags.';

  @override
  String get importContactsDialog =>
      'Importa el archivo de Excel (.xlsx) más reciente desde la carpeta local NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Archivos > En mi iPhone > NetBase > NetBase\n\nTambién puedes elegir manualmente un archivo XLSX concreto.';

  @override
  String get exportingContacts => 'Exportando contactos...';

  @override
  String get importingContacts => 'Importando contactos...';

  @override
  String contactsExportedTo(Object path) {
    return 'Contactos exportados a $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Error al exportar: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Error al importar: $error';
  }

  @override
  String get importResults => 'Resultados de importación';

  @override
  String totalContactsProcessed(int count) {
    return 'Contactos procesados: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Importados correctamente: $count';
  }

  @override
  String errors(int count) {
    return 'Errores: $count';
  }

  @override
  String get errorDetails => 'Detalles del error:';

  @override
  String andMoreErrors(int count) {
    return '... y $count errores más';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importación completada: $success/$total contactos importados';
  }
}
