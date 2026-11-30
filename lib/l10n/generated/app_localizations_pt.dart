// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Início';

  @override
  String get addContact => 'Adicionar contacto';

  @override
  String get editContact => 'Editar contacto';

  @override
  String get tags => 'Etiquetas';

  @override
  String get settings => 'Definições';

  @override
  String get appearance => 'Aparência';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Predefinição do sistema';

  @override
  String get followsDeviceLanguage => 'Usa o idioma do dispositivo';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get enabled => 'Ativado';

  @override
  String get disabled => 'Desativado';

  @override
  String get xlsxExportStyle => 'Estilo de exportação XLSX';

  @override
  String get premiumAppearance => 'Aparência premium';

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
  String get connectGoogleDrive => 'Ligar ao Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Criar cópia de segurança e ativar cópia automática';

  @override
  String get googleDriveError => 'Erro do Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive ligado';

  @override
  String get connectedAccount => 'Conta ligada';

  @override
  String get autoBackup => 'Cópia automática';

  @override
  String get backupNow => 'Criar cópia agora';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Guardar o XLSX atual no Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Restaurar a partir do Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importar o XLSX mais recente do Google Drive';

  @override
  String get disconnectGoogleDrive => 'Desligar Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Desativa a cópia automática neste dispositivo';

  @override
  String get lastDriveWarning => 'Último aviso do Drive';

  @override
  String get dataManagement => 'Gestão de dados';

  @override
  String get exportContacts => 'Exportar contactos';

  @override
  String get importContacts => 'Importar contactos';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Guardar XLSX na pasta local NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importar o XLSX mais recente da pasta NetBase';

  @override
  String get statistics => 'Estatísticas';

  @override
  String get totalContacts => 'Total de contactos';

  @override
  String get favoriteContacts => 'Contactos favoritos';

  @override
  String get totalTags => 'Total de etiquetas';

  @override
  String get about => 'Sobre';

  @override
  String get appVersion => 'Versão da app';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Ajuda e suporte';

  @override
  String get privacyPolicyBody =>
      'Política de privacidade da NetBase\n\n1. Recolha de dados\nA NetBase guarda as informações dos seus contactos localmente no dispositivo. Não recolhemos nem enviamos os seus dados pessoais para servidores externos.\n\n2. Armazenamento de dados\nTodos os dados dos contactos são guardados localmente numa base de dados SQLite. A cópia de segurança opcional no Google Drive requer o seu consentimento explícito.\n\n3. Permissões\nA app pode pedir permissões para contactos, armazenamento e câmara para disponibilizar todas as funcionalidades.\n\n4. Serviços de terceiros\nA integração com o Google Drive é opcional e segue a política de privacidade da Google.';

  @override
  String get helpAndSupportBody =>
      'Ajuda da NetBase\n\nPrimeiros passos:\n• Toque no botão + para adicionar o seu primeiro contacto\n• Use etiquetas para organizar contactos por interesses ou grupos\n• Deslize um contacto para a esquerda para o marcar como favorito\n• Deslize um contacto para a direita para o eliminar\n\nFuncionalidades:\n• Procurar contactos por nome, email ou telefone\n• Filtrar por categorias e etiquetas\n• Suporte para tema claro e escuro\n• Armazenamento local dos dados para maior privacidade\n\nPrecisa de mais ajuda?\nContacte-nos em pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Eliminar';

  @override
  String get close => 'Fechar';

  @override
  String get edit => 'Editar';

  @override
  String get share => 'Partilhar';

  @override
  String get save => 'Guardar';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get undo => 'Anular';

  @override
  String get favorite => 'Favorito';

  @override
  String get unfavorite => 'Remover dos favoritos';

  @override
  String get chooseFile => 'Escolher ficheiro';

  @override
  String get importLatest => 'Importar mais recente';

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
  String get searchContacts => 'Procurar contactos...';

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get showAllContacts => 'Mostrar todos os contactos';

  @override
  String get showFavoritesOnly => 'Mostrar apenas favoritos';

  @override
  String get errorLoadingContacts => 'Erro ao carregar contactos';

  @override
  String get noContactsFound => 'Nenhum contacto encontrado';

  @override
  String get noContactsYet => 'Ainda não há contactos';

  @override
  String get tryAdjustingFilters => 'Tente ajustar os filtros';

  @override
  String get addFirstContactToStart =>
      'Adicione o seu primeiro contacto para começar';

  @override
  String contactDeleted(Object name) {
    return '$name eliminado';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name atualizado',
        'false': '$name adicionado com sucesso',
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
        'true': 'Não foi possível atualizar o contacto: $error',
        'false': 'Não foi possível adicionar o contacto: $error',
        'other': 'Não foi possível guardar o contacto: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Informações básicas';

  @override
  String get contactInformation => 'Informações de contacto';

  @override
  String get socialMedia => 'Redes sociais';

  @override
  String get noSocialLinksAdded => 'Nenhuma ligação social adicionada';

  @override
  String get addSocialLink => 'Adicionar ligação social';

  @override
  String get editSocialLink => 'Editar ligação social';

  @override
  String get platform => 'Plataforma';

  @override
  String get customPlatformName => 'Nome personalizado da plataforma';

  @override
  String get profileUrl => 'URL do perfil';

  @override
  String get urlCannotBeEmpty => 'O URL não pode estar vazio';

  @override
  String get other => 'Outro';

  @override
  String get workInformation => 'Informações profissionais';

  @override
  String get organization => 'Organização';

  @override
  String get additionalInformation => 'Informações adicionais';

  @override
  String get addToFavorites => 'Adicionar aos favoritos';

  @override
  String get removeFromFavorites => 'Remover dos favoritos';

  @override
  String get addedToFavorites => 'Adicionado aos favoritos';

  @override
  String get removedFromFavorites => 'Removido dos favoritos';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get contactCopiedToClipboard =>
      'Contacto copiado para a área de transferência';

  @override
  String get firstName => 'Nome próprio';

  @override
  String get lastName => 'Apelido';

  @override
  String get phone => 'Telefone';

  @override
  String get email => 'Email';

  @override
  String get address => 'Morada';

  @override
  String get website => 'Site';

  @override
  String get company => 'Empresa';

  @override
  String get jobTitle => 'Cargo';

  @override
  String get category => 'Categoria';

  @override
  String get categories => 'Categorias';

  @override
  String get notes => 'Notas';

  @override
  String get saveContact => 'Guardar contacto';

  @override
  String get saveChanges => 'Guardar alterações';

  @override
  String get savingContact => 'A guardar contacto...';

  @override
  String get savingChanges => 'A guardar alterações...';

  @override
  String get firstNameRequired => 'O nome próprio é obrigatório';

  @override
  String get invalidEmail => 'Introduza um email válido';

  @override
  String get invalidWebsite => 'Introduza um site válido';

  @override
  String get contactUpdated => 'Contacto atualizado';

  @override
  String get contactSaved => 'Contacto guardado';

  @override
  String get failedToSaveContact => 'Não foi possível guardar o contacto';

  @override
  String get deleteContact => 'Eliminar contacto';

  @override
  String confirmDeleteContact(Object name) {
    return 'Tem a certeza de que pretende eliminar $name?';
  }

  @override
  String get searchTags => 'Procurar etiquetas...';

  @override
  String get createTag => 'Criar etiqueta';

  @override
  String get editTag => 'Editar etiqueta';

  @override
  String get tagName => 'Nome da etiqueta';

  @override
  String get enterTagName => 'Introduza o nome da etiqueta';

  @override
  String get tagNameRequired => 'O nome da etiqueta é obrigatório';

  @override
  String get tagNameTooLong =>
      'O nome da etiqueta deve ter 50 caracteres ou menos';

  @override
  String get color => 'Cor';

  @override
  String get tagPreview => 'Pré-visualização da etiqueta';

  @override
  String get update => 'Atualizar';

  @override
  String tagCreated(Object name) {
    return 'Etiqueta \"$name\" criada';
  }

  @override
  String tagUpdated(Object name) {
    return 'Etiqueta \"$name\" atualizada';
  }

  @override
  String tagDeleted(Object name) {
    return 'Etiqueta \"$name\" eliminada';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Não foi possível criar a etiqueta: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Não foi possível atualizar a etiqueta: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Não foi possível eliminar a etiqueta: $error';
  }

  @override
  String get deleteTag => 'Eliminar etiqueta';

  @override
  String confirmDeleteTag(Object name) {
    return 'Tem a certeza de que pretende eliminar \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contactos',
      one: '1 contacto',
    );
    return 'Esta etiqueta é usada por $_temp0. Será removida de todos os contactos.';
  }

  @override
  String get noTagsYet => 'Ainda não há etiquetas';

  @override
  String get noTagsFound => 'Nenhuma etiqueta encontrada';

  @override
  String get createFirstTag =>
      'Crie a sua primeira etiqueta para organizar contactos';

  @override
  String get tryDifferentSearch => 'Tente outro termo de pesquisa';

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
  String get searchOrCreateTags => 'Procurar ou criar etiquetas';

  @override
  String get selectedTags => 'Etiquetas selecionadas';

  @override
  String get availableTags => 'Etiquetas disponíveis';

  @override
  String createTagNamed(Object name) {
    return 'Criar \"$name\"';
  }

  @override
  String get categoryPersonal => 'Pessoal';

  @override
  String get categoryWork => 'Trabalho';

  @override
  String get categoryFamily => 'Família';

  @override
  String get categoryFriends => 'Amigos';

  @override
  String get categoryBusiness => 'Negócios';

  @override
  String get xlsxExportStylePremium => 'Estilo de exportação XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Claro padrão';

  @override
  String get xlsxStyleDarkMode => 'Modo escuro';

  @override
  String get xlsxStyleCorporateBlue => 'Azul empresarial';

  @override
  String get xlsxStyleEmeraldGreen => 'Verde esmeralda';

  @override
  String get xlsxStyleMidnightPurple => 'Roxo meia-noite';

  @override
  String get xlsxStyleOceanTeal => 'Verde-petróleo oceano';

  @override
  String get xlsxStyleRoseGold => 'Ouro rosé';

  @override
  String get exportContactsDialog =>
      'A NetBase vai guardar um ficheiro Excel (.xlsx) em:\n\nAndroid: Downloads/NetBase\niPhone: Ficheiros > No meu iPhone > NetBase > NetBase\n\nO ficheiro contém as folhas Contacts e Tags.';

  @override
  String get importContactsDialog =>
      'Importe o ficheiro Excel (.xlsx) mais recente da pasta local NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Ficheiros > No meu iPhone > NetBase > NetBase\n\nTambém pode escolher manualmente um ficheiro XLSX específico.';

  @override
  String get exportingContacts => 'A exportar contactos...';

  @override
  String get importingContacts => 'A importar contactos...';

  @override
  String contactsExportedTo(Object path) {
    return 'Contactos exportados para $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Falha na exportação: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Falha na importação: $error';
  }

  @override
  String get importResults => 'Resultados da importação';

  @override
  String totalContactsProcessed(int count) {
    return 'Contactos processados: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Importados com sucesso: $count';
  }

  @override
  String errors(int count) {
    return 'Erros: $count';
  }

  @override
  String get errorDetails => 'Detalhes do erro:';

  @override
  String andMoreErrors(int count) {
    return '... e mais $count erros';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importação concluída: $success/$total contactos importados';
  }
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Início';

  @override
  String get addContact => 'Adicionar contato';

  @override
  String get editContact => 'Editar contato';

  @override
  String get tags => 'Tags';

  @override
  String get settings => 'Configurações';

  @override
  String get appearance => 'Aparência';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Padrão do sistema';

  @override
  String get followsDeviceLanguage => 'Usa o idioma do dispositivo';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get enabled => 'Ativado';

  @override
  String get disabled => 'Desativado';

  @override
  String get xlsxExportStyle => 'Estilo de exportação XLSX';

  @override
  String get premiumAppearance => 'Aparência premium';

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
  String get connectGoogleDrive => 'Conectar ao Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Criar arquivo de backup e ativar Backup automático';

  @override
  String get googleDriveError => 'Erro do Google Drive';

  @override
  String get googleDriveConnected => 'Google Drive conectado';

  @override
  String get connectedAccount => 'Conta conectada';

  @override
  String get autoBackup => 'Backup automático';

  @override
  String get backupNow => 'Fazer backup agora';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Salvar o XLSX atual no Google Drive';

  @override
  String get restoreFromGoogleDrive => 'Restaurar do Google Drive';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Importar o XLSX mais recente do Google Drive';

  @override
  String get disconnectGoogleDrive => 'Desconectar Google Drive';

  @override
  String get turnsOffAutoBackup =>
      'Desativa o Backup automático neste dispositivo';

  @override
  String get lastDriveWarning => 'Último aviso do Drive';

  @override
  String get dataManagement => 'Gerenciamento de dados';

  @override
  String get exportContacts => 'Exportar contatos';

  @override
  String get importContacts => 'Importar contatos';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Salvar XLSX na pasta local NetBase';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Importar o XLSX mais recente da pasta NetBase';

  @override
  String get statistics => 'Estatísticas';

  @override
  String get totalContacts => 'Total de contatos';

  @override
  String get favoriteContacts => 'Contatos favoritos';

  @override
  String get totalTags => 'Total de tags';

  @override
  String get about => 'Sobre';

  @override
  String get appVersion => 'Versão do app';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get helpAndSupport => 'Ajuda e suporte';

  @override
  String get privacyPolicyBody =>
      'Política de privacidade da NetBase\n\n1. Coleta de dados\nA NetBase armazena suas informações de contato localmente no seu dispositivo. Não coletamos nem transmitimos seus dados pessoais para servidores externos.\n\n2. Armazenamento de dados\nTodos os dados de contatos são armazenados localmente usando um banco de dados SQLite. O backup opcional no Google Drive exige seu consentimento explícito.\n\n3. Permissões\nO app pode solicitar permissões para contatos, armazenamento e câmera para oferecer todas as funcionalidades.\n\n4. Serviços de terceiros\nA integração com o Google Drive é opcional e segue a política de privacidade do Google.';

  @override
  String get helpAndSupportBody =>
      'Ajuda da NetBase\n\nPrimeiros passos:\n• Toque no botão + para adicionar seu primeiro contato\n• Use tags para organizar contatos por interesses ou grupos\n• Deslize um contato para a esquerda para marcá-lo como favorito\n• Deslize um contato para a direita para excluí-lo\n\nRecursos:\n• Pesquise contatos por nome, e-mail ou telefone\n• Filtre por categorias e tags\n• Suporte a tema claro e escuro\n• Armazenamento local de dados para mais privacidade\n\nPrecisa de mais ajuda?\nEntre em contato pelo pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Excluir';

  @override
  String get close => 'Fechar';

  @override
  String get edit => 'Editar';

  @override
  String get share => 'Compartilhar';

  @override
  String get save => 'Salvar';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get undo => 'Desfazer';

  @override
  String get favorite => 'Favorito';

  @override
  String get unfavorite => 'Remover dos favoritos';

  @override
  String get chooseFile => 'Escolher arquivo';

  @override
  String get importLatest => 'Importar mais recente';

  @override
  String get export => 'Exportar';

  @override
  String get import => 'Importar';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatos',
      one: '1 contato',
      zero: '0 contatos',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Pesquisar contatos...';

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get showAllContacts => 'Mostrar todos os contatos';

  @override
  String get showFavoritesOnly => 'Mostrar apenas favoritos';

  @override
  String get errorLoadingContacts => 'Erro ao carregar contatos';

  @override
  String get noContactsFound => 'Nenhum contato encontrado';

  @override
  String get noContactsYet => 'Ainda não há contatos';

  @override
  String get tryAdjustingFilters => 'Tente ajustar os filtros';

  @override
  String get addFirstContactToStart =>
      'Adicione seu primeiro contato para começar';

  @override
  String contactDeleted(Object name) {
    return '$name excluído';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name atualizado',
        'false': '$name adicionado com sucesso',
        'other': '$name salvo',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Não foi possível atualizar o contato: $error',
        'false': 'Não foi possível adicionar o contato: $error',
        'other': 'Não foi possível salvar o contato: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Informações básicas';

  @override
  String get contactInformation => 'Informações de contato';

  @override
  String get socialMedia => 'Redes sociais';

  @override
  String get noSocialLinksAdded => 'Nenhum link social adicionado';

  @override
  String get addSocialLink => 'Adicionar link social';

  @override
  String get editSocialLink => 'Editar link social';

  @override
  String get platform => 'Plataforma';

  @override
  String get customPlatformName => 'Nome personalizado da plataforma';

  @override
  String get profileUrl => 'URL do perfil';

  @override
  String get urlCannotBeEmpty => 'A URL não pode ficar vazia';

  @override
  String get other => 'Outro';

  @override
  String get workInformation => 'Informações profissionais';

  @override
  String get organization => 'Organização';

  @override
  String get additionalInformation => 'Informações adicionais';

  @override
  String get addToFavorites => 'Adicionar aos favoritos';

  @override
  String get removeFromFavorites => 'Remover dos favoritos';

  @override
  String get addedToFavorites => 'Adicionado aos favoritos';

  @override
  String get removedFromFavorites => 'Removido dos favoritos';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get contactCopiedToClipboard =>
      'Contato copiado para a área de transferência';

  @override
  String get firstName => 'Nome';

  @override
  String get lastName => 'Sobrenome';

  @override
  String get phone => 'Telefone';

  @override
  String get email => 'E-mail';

  @override
  String get address => 'Endereço';

  @override
  String get website => 'Site';

  @override
  String get company => 'Empresa';

  @override
  String get jobTitle => 'Cargo';

  @override
  String get category => 'Categoria';

  @override
  String get categories => 'Categorias';

  @override
  String get notes => 'Notas';

  @override
  String get saveContact => 'Salvar contato';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get savingContact => 'Salvando contato...';

  @override
  String get savingChanges => 'Salvando alterações...';

  @override
  String get firstNameRequired => 'O nome é obrigatório';

  @override
  String get invalidEmail => 'Digite um e-mail válido';

  @override
  String get invalidWebsite => 'Digite um site válido';

  @override
  String get contactUpdated => 'Contato atualizado';

  @override
  String get contactSaved => 'Contato salvo';

  @override
  String get failedToSaveContact => 'Não foi possível salvar o contato';

  @override
  String get deleteContact => 'Excluir contato';

  @override
  String confirmDeleteContact(Object name) {
    return 'Tem certeza de que deseja excluir $name?';
  }

  @override
  String get searchTags => 'Pesquisar tags...';

  @override
  String get createTag => 'Criar tag';

  @override
  String get editTag => 'Editar tag';

  @override
  String get tagName => 'Nome da tag';

  @override
  String get enterTagName => 'Digite o nome da tag';

  @override
  String get tagNameRequired => 'O nome da tag é obrigatório';

  @override
  String get tagNameTooLong => 'O nome da tag deve ter no máximo 50 caracteres';

  @override
  String get color => 'Cor';

  @override
  String get tagPreview => 'Prévia da tag';

  @override
  String get update => 'Atualizar';

  @override
  String tagCreated(Object name) {
    return 'Tag \"$name\" criada';
  }

  @override
  String tagUpdated(Object name) {
    return 'Tag \"$name\" atualizada';
  }

  @override
  String tagDeleted(Object name) {
    return 'Tag \"$name\" excluída';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Não foi possível criar a tag: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Não foi possível atualizar a tag: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Não foi possível excluir a tag: $error';
  }

  @override
  String get deleteTag => 'Excluir tag';

  @override
  String confirmDeleteTag(Object name) {
    return 'Tem certeza de que deseja excluir \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatos',
      one: '1 contato',
    );
    return 'Esta tag é usada por $_temp0. Ela será removida de todos os contatos.';
  }

  @override
  String get noTagsYet => 'Ainda não há tags';

  @override
  String get noTagsFound => 'Nenhuma tag encontrada';

  @override
  String get createFirstTag => 'Crie sua primeira tag para organizar contatos';

  @override
  String get tryDifferentSearch => 'Tente outro termo de pesquisa';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatos',
      one: '1 contato',
      zero: '0 contatos',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Pesquisar ou criar tags';

  @override
  String get selectedTags => 'Tags selecionadas';

  @override
  String get availableTags => 'Tags disponíveis';

  @override
  String createTagNamed(Object name) {
    return 'Criar \"$name\"';
  }

  @override
  String get categoryPersonal => 'Pessoal';

  @override
  String get categoryWork => 'Trabalho';

  @override
  String get categoryFamily => 'Família';

  @override
  String get categoryFriends => 'Amigos';

  @override
  String get categoryBusiness => 'Negócios';

  @override
  String get xlsxExportStylePremium => 'Estilo de exportação XLSX (premium)';

  @override
  String get xlsxStyleStandardLight => 'Claro padrão';

  @override
  String get xlsxStyleDarkMode => 'Modo escuro';

  @override
  String get xlsxStyleCorporateBlue => 'Azul corporativo';

  @override
  String get xlsxStyleEmeraldGreen => 'Verde esmeralda';

  @override
  String get xlsxStyleMidnightPurple => 'Roxo meia-noite';

  @override
  String get xlsxStyleOceanTeal => 'Verde-petróleo oceano';

  @override
  String get xlsxStyleRoseGold => 'Ouro rosé';

  @override
  String get exportContactsDialog =>
      'A NetBase vai salvar um arquivo Excel (.xlsx) em:\n\nAndroid: Downloads/NetBase\niPhone: Arquivos > No Meu iPhone > NetBase > NetBase\n\nO arquivo contém as abas Contacts e Tags.';

  @override
  String get importContactsDialog =>
      'Importe o arquivo Excel (.xlsx) mais recente da pasta local NetBase.\n\nAndroid: Downloads/NetBase\niPhone: Arquivos > No Meu iPhone > NetBase > NetBase\n\nVocê também pode escolher manualmente um arquivo XLSX específico.';

  @override
  String get exportingContacts => 'Exportando contatos...';

  @override
  String get importingContacts => 'Importando contatos...';

  @override
  String contactsExportedTo(Object path) {
    return 'Contatos exportados para $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Falha na exportação: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Falha na importação: $error';
  }

  @override
  String get importResults => 'Resultados da importação';

  @override
  String totalContactsProcessed(int count) {
    return 'Total de contatos processados: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Importados com sucesso: $count';
  }

  @override
  String errors(int count) {
    return 'Erros: $count';
  }

  @override
  String get errorDetails => 'Detalhes do erro:';

  @override
  String andMoreErrors(int count) {
    return '... e mais $count erros';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Importação concluída: $success/$total contatos importados';
  }
}
