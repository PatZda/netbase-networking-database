// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => '首页';

  @override
  String get addContact => '添加联系人';

  @override
  String get editContact => '编辑联系人';

  @override
  String get tags => '标签';

  @override
  String get settings => '设置';

  @override
  String get appearance => '外观';

  @override
  String get language => '语言';

  @override
  String get systemDefault => '系统默认';

  @override
  String get followsDeviceLanguage => '使用设备语言';

  @override
  String get darkMode => '深色模式';

  @override
  String get enabled => '已启用';

  @override
  String get disabled => '已停用';

  @override
  String get xlsxExportStyle => 'XLSX 导出样式';

  @override
  String get premiumAppearance => '高级外观';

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
  String get connectGoogleDrive => '连接 Google Drive';

  @override
  String get createBackupAndEnableAutoBackup => '创建备份文件并启用自动备份';

  @override
  String get googleDriveError => 'Google Drive 错误';

  @override
  String get googleDriveConnected => '已连接 Google Drive';

  @override
  String get connectedAccount => '已连接的账号';

  @override
  String get autoBackup => '自动备份';

  @override
  String get backupNow => '立即备份';

  @override
  String get saveCurrentXlsxToGoogleDrive => '将当前 XLSX 保存到 Google Drive';

  @override
  String get restoreFromGoogleDrive => '从 Google Drive 恢复';

  @override
  String get importNewestXlsxFromGoogleDrive => '从 Google Drive 导入最新 XLSX';

  @override
  String get disconnectGoogleDrive => '断开 Google Drive 连接';

  @override
  String get turnsOffAutoBackup => '关闭此设备上的自动备份';

  @override
  String get lastDriveWarning => '上次 Drive 警告';

  @override
  String get dataManagement => '数据管理';

  @override
  String get exportContacts => '导出联系人';

  @override
  String get importContacts => '导入联系人';

  @override
  String get saveXlsxToLocalNetBaseFolder => '将 XLSX 保存到本地 NetBase 文件夹';

  @override
  String get importLatestXlsxFromNetBaseFolder => '从 NetBase 文件夹导入最新 XLSX';

  @override
  String get statistics => '统计';

  @override
  String get totalContacts => '联系人总数';

  @override
  String get favoriteContacts => '收藏联系人';

  @override
  String get totalTags => '标签总数';

  @override
  String get about => '关于';

  @override
  String get appVersion => '应用版本';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => '帮助与支持';

  @override
  String get privacyPolicyBody =>
      'NetBase 隐私政策\n\n1. 数据收集\nNetBase 会将您的联系人信息本地保存在您的设备上。我们不会收集您的个人数据，也不会将其传输到外部服务器。\n\n2. 数据存储\n所有联系人数据都会使用 SQLite 数据库本地存储。可选的 Google Drive 备份需要您明确同意。\n\n3. 权限\n为了提供完整功能，应用可能会请求联系人、存储和相机权限。\n\n4. 第三方服务\nGoogle Drive 集成是可选功能，并遵循 Google 的隐私政策。';

  @override
  String get helpAndSupportBody =>
      'NetBase 帮助\n\n开始使用：\n• 点击 + 按钮添加您的第一个联系人\n• 使用标签按兴趣或群组整理联系人\n• 向左滑动联系人可标记为收藏\n• 向右滑动联系人可删除\n\n功能：\n• 按姓名、电子邮件或电话搜索联系人\n• 按类别和标签筛选\n• 支持深色/浅色主题\n• 本地数据存储，保护隐私\n\n需要更多帮助？\n请通过 pat.zdziabek@gmail.com 联系我们';

  @override
  String get cancel => '取消';

  @override
  String get ok => '确定';

  @override
  String get delete => '删除';

  @override
  String get close => '关闭';

  @override
  String get edit => '编辑';

  @override
  String get share => '分享';

  @override
  String get save => '保存';

  @override
  String get retry => '重试';

  @override
  String get undo => '撤销';

  @override
  String get favorite => '收藏';

  @override
  String get unfavorite => '取消收藏';

  @override
  String get chooseFile => '选择文件';

  @override
  String get importLatest => '导入最新文件';

  @override
  String get export => '导出';

  @override
  String get import => '导入';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个联系人',
      one: '1 个联系人',
      zero: '0 个联系人',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => '搜索联系人...';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get showAllContacts => '显示所有联系人';

  @override
  String get showFavoritesOnly => '仅显示收藏';

  @override
  String get errorLoadingContacts => '加载联系人时出错';

  @override
  String get noContactsFound => '未找到联系人';

  @override
  String get noContactsYet => '还没有联系人';

  @override
  String get tryAdjustingFilters => '请尝试调整筛选条件';

  @override
  String get addFirstContactToStart => '添加第一个联系人即可开始';

  @override
  String contactDeleted(Object name) {
    return '已删除 $name';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '已更新 $name',
        'false': '已成功添加 $name',
        'other': '已保存 $name',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '无法更新联系人：$error',
        'false': '无法添加联系人：$error',
        'other': '无法保存联系人：$error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => '基本信息';

  @override
  String get contactInformation => '联系信息';

  @override
  String get socialMedia => '社交媒体';

  @override
  String get noSocialLinksAdded => '未添加社交链接';

  @override
  String get addSocialLink => '添加社交链接';

  @override
  String get editSocialLink => '编辑社交链接';

  @override
  String get platform => '平台';

  @override
  String get customPlatformName => '自定义平台名称';

  @override
  String get profileUrl => '个人资料 URL';

  @override
  String get urlCannotBeEmpty => 'URL 不能为空';

  @override
  String get other => '其他';

  @override
  String get workInformation => '工作信息';

  @override
  String get organization => '组织';

  @override
  String get additionalInformation => '附加信息';

  @override
  String get addToFavorites => '添加到收藏';

  @override
  String get removeFromFavorites => '从收藏中移除';

  @override
  String get addedToFavorites => '已添加到收藏';

  @override
  String get removedFromFavorites => '已从收藏中移除';

  @override
  String get copiedToClipboard => '已复制到剪贴板';

  @override
  String get contactCopiedToClipboard => '联系人已复制到剪贴板';

  @override
  String get firstName => '名字';

  @override
  String get lastName => '姓氏';

  @override
  String get phone => '电话';

  @override
  String get email => '电子邮件';

  @override
  String get address => '地址';

  @override
  String get website => '网站';

  @override
  String get company => '公司';

  @override
  String get jobTitle => '职位';

  @override
  String get category => '类别';

  @override
  String get categories => '类别';

  @override
  String get notes => '备注';

  @override
  String get saveContact => '保存联系人';

  @override
  String get saveChanges => '保存更改';

  @override
  String get savingContact => '正在保存联系人...';

  @override
  String get savingChanges => '正在保存更改...';

  @override
  String get firstNameRequired => '名字为必填项';

  @override
  String get invalidEmail => '请输入有效的电子邮件';

  @override
  String get invalidWebsite => '请输入有效的网站';

  @override
  String get contactUpdated => '联系人已更新';

  @override
  String get contactSaved => '联系人已保存';

  @override
  String get failedToSaveContact => '无法保存联系人';

  @override
  String get deleteContact => '删除联系人';

  @override
  String confirmDeleteContact(Object name) {
    return '确定要删除 $name 吗？';
  }

  @override
  String get searchTags => '搜索标签...';

  @override
  String get createTag => '创建标签';

  @override
  String get editTag => '编辑标签';

  @override
  String get tagName => '标签名称';

  @override
  String get enterTagName => '输入标签名称';

  @override
  String get tagNameRequired => '标签名称为必填项';

  @override
  String get tagNameTooLong => '标签名称不能超过 50 个字符';

  @override
  String get color => '颜色';

  @override
  String get tagPreview => '标签预览';

  @override
  String get update => '更新';

  @override
  String tagCreated(Object name) {
    return '已创建标签“$name”';
  }

  @override
  String tagUpdated(Object name) {
    return '已更新标签“$name”';
  }

  @override
  String tagDeleted(Object name) {
    return '已删除标签“$name”';
  }

  @override
  String failedToCreateTag(Object error) {
    return '无法创建标签：$error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return '无法更新标签：$error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return '无法删除标签：$error';
  }

  @override
  String get deleteTag => '删除标签';

  @override
  String confirmDeleteTag(Object name) {
    return '确定要删除“$name”吗？';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个联系人',
      one: '1 个联系人',
    );
    return '此标签已被 $_temp0使用。它将从所有联系人中移除。';
  }

  @override
  String get noTagsYet => '还没有标签';

  @override
  String get noTagsFound => '未找到标签';

  @override
  String get createFirstTag => '创建第一个标签来整理联系人';

  @override
  String get tryDifferentSearch => '请尝试其他搜索词';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个联系人',
      one: '1 个联系人',
      zero: '0 个联系人',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => '搜索或创建标签';

  @override
  String get selectedTags => '已选标签';

  @override
  String get availableTags => '可用标签';

  @override
  String createTagNamed(Object name) {
    return '创建“$name”';
  }

  @override
  String get categoryPersonal => '个人';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryFamily => '家庭';

  @override
  String get categoryFriends => '朋友';

  @override
  String get categoryBusiness => '商务';

  @override
  String get xlsxExportStylePremium => 'XLSX 导出样式（高级）';

  @override
  String get xlsxStyleStandardLight => '标准浅色';

  @override
  String get xlsxStyleDarkMode => '深色模式';

  @override
  String get xlsxStyleCorporateBlue => '企业蓝';

  @override
  String get xlsxStyleEmeraldGreen => '祖母绿';

  @override
  String get xlsxStyleMidnightPurple => '午夜紫';

  @override
  String get xlsxStyleOceanTeal => '海洋青色';

  @override
  String get xlsxStyleRoseGold => '玫瑰金';

  @override
  String get exportContactsDialog =>
      'NetBase 会将 Excel (.xlsx) 文件保存到：\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n该文件包含 Contacts 和 Tags 工作表。';

  @override
  String get importContactsDialog =>
      '从本地 NetBase 文件夹导入最新的 Excel (.xlsx) 文件。\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n您也可以手动选择指定的 XLSX 文件。';

  @override
  String get exportingContacts => '正在导出联系人...';

  @override
  String get importingContacts => '正在导入联系人...';

  @override
  String contactsExportedTo(Object path) {
    return '联系人已导出到 $path';
  }

  @override
  String exportFailed(Object error) {
    return '导出失败：$error';
  }

  @override
  String importFailed(Object error) {
    return '导入失败：$error';
  }

  @override
  String get importResults => '导入结果';

  @override
  String totalContactsProcessed(int count) {
    return '已处理联系人总数：$count';
  }

  @override
  String successfullyImported(int count) {
    return '成功导入：$count';
  }

  @override
  String errors(int count) {
    return '错误：$count';
  }

  @override
  String get errorDetails => '错误详情：';

  @override
  String andMoreErrors(int count) {
    return '... 还有 $count 个错误';
  }

  @override
  String importCompleted(int success, int total) {
    return '导入完成：已导入 $success/$total 个联系人';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => '首页';

  @override
  String get addContact => '添加联系人';

  @override
  String get editContact => '编辑联系人';

  @override
  String get tags => '标签';

  @override
  String get settings => '设置';

  @override
  String get appearance => '外观';

  @override
  String get language => '语言';

  @override
  String get systemDefault => '系统默认';

  @override
  String get followsDeviceLanguage => '使用设备语言';

  @override
  String get darkMode => '深色模式';

  @override
  String get enabled => '已启用';

  @override
  String get disabled => '已停用';

  @override
  String get xlsxExportStyle => 'XLSX 导出样式';

  @override
  String get premiumAppearance => '高级外观';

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
  String get connectGoogleDrive => '连接 Google Drive';

  @override
  String get createBackupAndEnableAutoBackup => '创建备份文件并启用自动备份';

  @override
  String get googleDriveError => 'Google Drive 错误';

  @override
  String get googleDriveConnected => '已连接 Google Drive';

  @override
  String get connectedAccount => '已连接的账号';

  @override
  String get autoBackup => '自动备份';

  @override
  String get backupNow => '立即备份';

  @override
  String get saveCurrentXlsxToGoogleDrive => '将当前 XLSX 保存到 Google Drive';

  @override
  String get restoreFromGoogleDrive => '从 Google Drive 恢复';

  @override
  String get importNewestXlsxFromGoogleDrive => '从 Google Drive 导入最新 XLSX';

  @override
  String get disconnectGoogleDrive => '断开 Google Drive 连接';

  @override
  String get turnsOffAutoBackup => '关闭此设备上的自动备份';

  @override
  String get lastDriveWarning => '上次 Drive 警告';

  @override
  String get dataManagement => '数据管理';

  @override
  String get exportContacts => '导出联系人';

  @override
  String get importContacts => '导入联系人';

  @override
  String get saveXlsxToLocalNetBaseFolder => '将 XLSX 保存到本地 NetBase 文件夹';

  @override
  String get importLatestXlsxFromNetBaseFolder => '从 NetBase 文件夹导入最新 XLSX';

  @override
  String get statistics => '统计';

  @override
  String get totalContacts => '联系人总数';

  @override
  String get favoriteContacts => '收藏联系人';

  @override
  String get totalTags => '标签总数';

  @override
  String get about => '关于';

  @override
  String get appVersion => '应用版本';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get helpAndSupport => '帮助与支持';

  @override
  String get privacyPolicyBody =>
      'NetBase 隐私政策\n\n1. 数据收集\nNetBase 会将您的联系人信息本地保存在您的设备上。我们不会收集您的个人数据，也不会将其传输到外部服务器。\n\n2. 数据存储\n所有联系人数据都会使用 SQLite 数据库本地存储。可选的 Google Drive 备份需要您明确同意。\n\n3. 权限\n为了提供完整功能，应用可能会请求联系人、存储和相机权限。\n\n4. 第三方服务\nGoogle Drive 集成是可选功能，并遵循 Google 的隐私政策。';

  @override
  String get helpAndSupportBody =>
      'NetBase 帮助\n\n开始使用：\n• 点击 + 按钮添加您的第一个联系人\n• 使用标签按兴趣或群组整理联系人\n• 向左滑动联系人可标记为收藏\n• 向右滑动联系人可删除\n\n功能：\n• 按姓名、电子邮件或电话搜索联系人\n• 按类别和标签筛选\n• 支持深色/浅色主题\n• 本地数据存储，保护隐私\n\n需要更多帮助？\n请通过 pat.zdziabek@gmail.com 联系我们';

  @override
  String get cancel => '取消';

  @override
  String get ok => '确定';

  @override
  String get delete => '删除';

  @override
  String get close => '关闭';

  @override
  String get edit => '编辑';

  @override
  String get share => '分享';

  @override
  String get save => '保存';

  @override
  String get retry => '重试';

  @override
  String get undo => '撤销';

  @override
  String get favorite => '收藏';

  @override
  String get unfavorite => '取消收藏';

  @override
  String get chooseFile => '选择文件';

  @override
  String get importLatest => '导入最新文件';

  @override
  String get export => '导出';

  @override
  String get import => '导入';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个联系人',
      one: '1 个联系人',
      zero: '0 个联系人',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => '搜索联系人...';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get showAllContacts => '显示所有联系人';

  @override
  String get showFavoritesOnly => '仅显示收藏';

  @override
  String get errorLoadingContacts => '加载联系人时出错';

  @override
  String get noContactsFound => '未找到联系人';

  @override
  String get noContactsYet => '还没有联系人';

  @override
  String get tryAdjustingFilters => '请尝试调整筛选条件';

  @override
  String get addFirstContactToStart => '添加第一个联系人即可开始';

  @override
  String contactDeleted(Object name) {
    return '已删除 $name';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '已更新 $name',
        'false': '已成功添加 $name',
        'other': '已保存 $name',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '无法更新联系人：$error',
        'false': '无法添加联系人：$error',
        'other': '无法保存联系人：$error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => '基本信息';

  @override
  String get contactInformation => '联系信息';

  @override
  String get socialMedia => '社交媒体';

  @override
  String get noSocialLinksAdded => '未添加社交链接';

  @override
  String get addSocialLink => '添加社交链接';

  @override
  String get editSocialLink => '编辑社交链接';

  @override
  String get platform => '平台';

  @override
  String get customPlatformName => '自定义平台名称';

  @override
  String get profileUrl => '个人资料 URL';

  @override
  String get urlCannotBeEmpty => 'URL 不能为空';

  @override
  String get other => '其他';

  @override
  String get workInformation => '工作信息';

  @override
  String get organization => '组织';

  @override
  String get additionalInformation => '附加信息';

  @override
  String get addToFavorites => '添加到收藏';

  @override
  String get removeFromFavorites => '从收藏中移除';

  @override
  String get addedToFavorites => '已添加到收藏';

  @override
  String get removedFromFavorites => '已从收藏中移除';

  @override
  String get copiedToClipboard => '已复制到剪贴板';

  @override
  String get contactCopiedToClipboard => '联系人已复制到剪贴板';

  @override
  String get firstName => '名字';

  @override
  String get lastName => '姓氏';

  @override
  String get phone => '电话';

  @override
  String get email => '电子邮件';

  @override
  String get address => '地址';

  @override
  String get website => '网站';

  @override
  String get company => '公司';

  @override
  String get jobTitle => '职位';

  @override
  String get category => '类别';

  @override
  String get categories => '类别';

  @override
  String get notes => '备注';

  @override
  String get saveContact => '保存联系人';

  @override
  String get saveChanges => '保存更改';

  @override
  String get savingContact => '正在保存联系人...';

  @override
  String get savingChanges => '正在保存更改...';

  @override
  String get firstNameRequired => '名字为必填项';

  @override
  String get invalidEmail => '请输入有效的电子邮件';

  @override
  String get invalidWebsite => '请输入有效的网站';

  @override
  String get contactUpdated => '联系人已更新';

  @override
  String get contactSaved => '联系人已保存';

  @override
  String get failedToSaveContact => '无法保存联系人';

  @override
  String get deleteContact => '删除联系人';

  @override
  String confirmDeleteContact(Object name) {
    return '确定要删除 $name 吗？';
  }

  @override
  String get searchTags => '搜索标签...';

  @override
  String get createTag => '创建标签';

  @override
  String get editTag => '编辑标签';

  @override
  String get tagName => '标签名称';

  @override
  String get enterTagName => '输入标签名称';

  @override
  String get tagNameRequired => '标签名称为必填项';

  @override
  String get tagNameTooLong => '标签名称不能超过 50 个字符';

  @override
  String get color => '颜色';

  @override
  String get tagPreview => '标签预览';

  @override
  String get update => '更新';

  @override
  String tagCreated(Object name) {
    return '已创建标签“$name”';
  }

  @override
  String tagUpdated(Object name) {
    return '已更新标签“$name”';
  }

  @override
  String tagDeleted(Object name) {
    return '已删除标签“$name”';
  }

  @override
  String failedToCreateTag(Object error) {
    return '无法创建标签：$error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return '无法更新标签：$error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return '无法删除标签：$error';
  }

  @override
  String get deleteTag => '删除标签';

  @override
  String confirmDeleteTag(Object name) {
    return '确定要删除“$name”吗？';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个联系人',
      one: '1 个联系人',
    );
    return '此标签已被 $_temp0使用。它将从所有联系人中移除。';
  }

  @override
  String get noTagsYet => '还没有标签';

  @override
  String get noTagsFound => '未找到标签';

  @override
  String get createFirstTag => '创建第一个标签来整理联系人';

  @override
  String get tryDifferentSearch => '请尝试其他搜索词';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个联系人',
      one: '1 个联系人',
      zero: '0 个联系人',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => '搜索或创建标签';

  @override
  String get selectedTags => '已选标签';

  @override
  String get availableTags => '可用标签';

  @override
  String createTagNamed(Object name) {
    return '创建“$name”';
  }

  @override
  String get categoryPersonal => '个人';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryFamily => '家庭';

  @override
  String get categoryFriends => '朋友';

  @override
  String get categoryBusiness => '商务';

  @override
  String get xlsxExportStylePremium => 'XLSX 导出样式（高级）';

  @override
  String get xlsxStyleStandardLight => '标准浅色';

  @override
  String get xlsxStyleDarkMode => '深色模式';

  @override
  String get xlsxStyleCorporateBlue => '企业蓝';

  @override
  String get xlsxStyleEmeraldGreen => '祖母绿';

  @override
  String get xlsxStyleMidnightPurple => '午夜紫';

  @override
  String get xlsxStyleOceanTeal => '海洋青色';

  @override
  String get xlsxStyleRoseGold => '玫瑰金';

  @override
  String get exportContactsDialog =>
      'NetBase 会将 Excel (.xlsx) 文件保存到：\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n该文件包含 Contacts 和 Tags 工作表。';

  @override
  String get importContactsDialog =>
      '从本地 NetBase 文件夹导入最新的 Excel (.xlsx) 文件。\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n您也可以手动选择指定的 XLSX 文件。';

  @override
  String get exportingContacts => '正在导出联系人...';

  @override
  String get importingContacts => '正在导入联系人...';

  @override
  String contactsExportedTo(Object path) {
    return '联系人已导出到 $path';
  }

  @override
  String exportFailed(Object error) {
    return '导出失败：$error';
  }

  @override
  String importFailed(Object error) {
    return '导入失败：$error';
  }

  @override
  String get importResults => '导入结果';

  @override
  String totalContactsProcessed(int count) {
    return '已处理联系人总数：$count';
  }

  @override
  String successfullyImported(int count) {
    return '成功导入：$count';
  }

  @override
  String errors(int count) {
    return '错误：$count';
  }

  @override
  String get errorDetails => '错误详情：';

  @override
  String andMoreErrors(int count) {
    return '... 还有 $count 个错误';
  }

  @override
  String importCompleted(int success, int total) {
    return '导入完成：已导入 $success/$total 个联系人';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => '首頁';

  @override
  String get addContact => '新增聯絡人';

  @override
  String get editContact => '編輯聯絡人';

  @override
  String get tags => '標籤';

  @override
  String get settings => '設定';

  @override
  String get appearance => '外觀';

  @override
  String get language => '語言';

  @override
  String get systemDefault => '系統預設';

  @override
  String get followsDeviceLanguage => '使用裝置語言';

  @override
  String get darkMode => '深色模式';

  @override
  String get enabled => '已啟用';

  @override
  String get disabled => '已停用';

  @override
  String get xlsxExportStyle => 'XLSX 匯出樣式';

  @override
  String get premiumAppearance => '進階外觀';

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
  String get connectGoogleDrive => '連接 Google Drive';

  @override
  String get createBackupAndEnableAutoBackup => '建立備份檔並啟用自動備份';

  @override
  String get googleDriveError => 'Google Drive 錯誤';

  @override
  String get googleDriveConnected => '已連接 Google Drive';

  @override
  String get connectedAccount => '已連接的帳戶';

  @override
  String get autoBackup => '自動備份';

  @override
  String get backupNow => '立即備份';

  @override
  String get saveCurrentXlsxToGoogleDrive => '將目前 XLSX 儲存到 Google Drive';

  @override
  String get restoreFromGoogleDrive => '從 Google Drive 還原';

  @override
  String get importNewestXlsxFromGoogleDrive => '從 Google Drive 匯入最新 XLSX';

  @override
  String get disconnectGoogleDrive => '中斷 Google Drive 連接';

  @override
  String get turnsOffAutoBackup => '關閉此裝置上的自動備份';

  @override
  String get lastDriveWarning => '上次 Drive 警告';

  @override
  String get dataManagement => '資料管理';

  @override
  String get exportContacts => '匯出聯絡人';

  @override
  String get importContacts => '匯入聯絡人';

  @override
  String get saveXlsxToLocalNetBaseFolder => '將 XLSX 儲存到本機 NetBase 資料夾';

  @override
  String get importLatestXlsxFromNetBaseFolder => '從 NetBase 資料夾匯入最新 XLSX';

  @override
  String get statistics => '統計';

  @override
  String get totalContacts => '聯絡人總數';

  @override
  String get favoriteContacts => '最愛聯絡人';

  @override
  String get totalTags => '標籤總數';

  @override
  String get about => '關於';

  @override
  String get appVersion => '應用程式版本';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get helpAndSupport => '說明與支援';

  @override
  String get privacyPolicyBody =>
      'NetBase 隱私權政策\n\n1. 資料收集\nNetBase 會將您的聯絡人資料儲存在您的裝置本機。我們不會收集您的個人資料，也不會將其傳送到外部伺服器。\n\n2. 資料儲存\n所有聯絡人資料都會使用 SQLite 資料庫儲存在本機。選用的 Google Drive 備份需要您明確同意。\n\n3. 權限\n為了提供完整功能，應用程式可能會要求聯絡人、儲存空間和相機權限。\n\n4. 第三方服務\nGoogle Drive 整合是選用功能，並遵循 Google 的隱私權政策。';

  @override
  String get helpAndSupportBody =>
      'NetBase 說明\n\n開始使用：\n• 點選 + 按鈕新增第一位聯絡人\n• 使用標籤依興趣或群組整理聯絡人\n• 向左滑動聯絡人可標記為最愛\n• 向右滑動聯絡人可刪除\n\n功能：\n• 依姓名、電子郵件或電話搜尋聯絡人\n• 依類別和標籤篩選\n• 支援深色/淺色主題\n• 本機資料儲存，保護隱私\n\n需要更多協助？\n請透過 pat.zdziabek@gmail.com 聯絡我們';

  @override
  String get cancel => '取消';

  @override
  String get ok => '確定';

  @override
  String get delete => '刪除';

  @override
  String get close => '關閉';

  @override
  String get edit => '編輯';

  @override
  String get share => '分享';

  @override
  String get save => '儲存';

  @override
  String get retry => '重試';

  @override
  String get undo => '復原';

  @override
  String get favorite => '最愛';

  @override
  String get unfavorite => '取消最愛';

  @override
  String get chooseFile => '選擇檔案';

  @override
  String get importLatest => '匯入最新檔案';

  @override
  String get export => '匯出';

  @override
  String get import => '匯入';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位聯絡人',
      one: '1 位聯絡人',
      zero: '0 位聯絡人',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => '搜尋聯絡人...';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get showAllContacts => '顯示所有聯絡人';

  @override
  String get showFavoritesOnly => '只顯示最愛';

  @override
  String get errorLoadingContacts => '載入聯絡人時發生錯誤';

  @override
  String get noContactsFound => '找不到聯絡人';

  @override
  String get noContactsYet => '尚無聯絡人';

  @override
  String get tryAdjustingFilters => '請嘗試調整篩選條件';

  @override
  String get addFirstContactToStart => '新增第一位聯絡人即可開始';

  @override
  String contactDeleted(Object name) {
    return '已刪除 $name';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '已更新 $name',
        'false': '已成功新增 $name',
        'other': '已儲存 $name',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '無法更新聯絡人：$error',
        'false': '無法新增聯絡人：$error',
        'other': '無法儲存聯絡人：$error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => '基本資料';

  @override
  String get contactInformation => '聯絡資料';

  @override
  String get socialMedia => '社群媒體';

  @override
  String get noSocialLinksAdded => '尚未新增社群連結';

  @override
  String get addSocialLink => '新增社群連結';

  @override
  String get editSocialLink => '編輯社群連結';

  @override
  String get platform => '平台';

  @override
  String get customPlatformName => '自訂平台名稱';

  @override
  String get profileUrl => '個人檔案 URL';

  @override
  String get urlCannotBeEmpty => 'URL 不可為空';

  @override
  String get other => '其他';

  @override
  String get workInformation => '工作資料';

  @override
  String get organization => '組織';

  @override
  String get additionalInformation => '其他資訊';

  @override
  String get addToFavorites => '加入最愛';

  @override
  String get removeFromFavorites => '從最愛移除';

  @override
  String get addedToFavorites => '已加入最愛';

  @override
  String get removedFromFavorites => '已從最愛移除';

  @override
  String get copiedToClipboard => '已複製到剪貼簿';

  @override
  String get contactCopiedToClipboard => '聯絡人已複製到剪貼簿';

  @override
  String get firstName => '名字';

  @override
  String get lastName => '姓氏';

  @override
  String get phone => '電話';

  @override
  String get email => '電子郵件';

  @override
  String get address => '地址';

  @override
  String get website => '網站';

  @override
  String get company => '公司';

  @override
  String get jobTitle => '職稱';

  @override
  String get category => '類別';

  @override
  String get categories => '類別';

  @override
  String get notes => '備註';

  @override
  String get saveContact => '儲存聯絡人';

  @override
  String get saveChanges => '儲存變更';

  @override
  String get savingContact => '正在儲存聯絡人...';

  @override
  String get savingChanges => '正在儲存變更...';

  @override
  String get firstNameRequired => '名字為必填';

  @override
  String get invalidEmail => '請輸入有效的電子郵件';

  @override
  String get invalidWebsite => '請輸入有效的網站';

  @override
  String get contactUpdated => '聯絡人已更新';

  @override
  String get contactSaved => '聯絡人已儲存';

  @override
  String get failedToSaveContact => '無法儲存聯絡人';

  @override
  String get deleteContact => '刪除聯絡人';

  @override
  String confirmDeleteContact(Object name) {
    return '確定要刪除 $name 嗎？';
  }

  @override
  String get searchTags => '搜尋標籤...';

  @override
  String get createTag => '建立標籤';

  @override
  String get editTag => '編輯標籤';

  @override
  String get tagName => '標籤名稱';

  @override
  String get enterTagName => '輸入標籤名稱';

  @override
  String get tagNameRequired => '標籤名稱為必填';

  @override
  String get tagNameTooLong => '標籤名稱不得超過 50 個字元';

  @override
  String get color => '顏色';

  @override
  String get tagPreview => '標籤預覽';

  @override
  String get update => '更新';

  @override
  String tagCreated(Object name) {
    return '已建立標籤「$name」';
  }

  @override
  String tagUpdated(Object name) {
    return '已更新標籤「$name」';
  }

  @override
  String tagDeleted(Object name) {
    return '已刪除標籤「$name」';
  }

  @override
  String failedToCreateTag(Object error) {
    return '無法建立標籤：$error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return '無法更新標籤：$error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return '無法刪除標籤：$error';
  }

  @override
  String get deleteTag => '刪除標籤';

  @override
  String confirmDeleteTag(Object name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位聯絡人',
      one: '1 位聯絡人',
    );
    return '此標籤已被 $_temp0使用。它將從所有聯絡人中移除。';
  }

  @override
  String get noTagsYet => '尚無標籤';

  @override
  String get noTagsFound => '找不到標籤';

  @override
  String get createFirstTag => '建立第一個標籤來整理聯絡人';

  @override
  String get tryDifferentSearch => '請嘗試其他搜尋字詞';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位聯絡人',
      one: '1 位聯絡人',
      zero: '0 位聯絡人',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => '搜尋或建立標籤';

  @override
  String get selectedTags => '已選標籤';

  @override
  String get availableTags => '可用標籤';

  @override
  String createTagNamed(Object name) {
    return '建立「$name」';
  }

  @override
  String get categoryPersonal => '個人';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryFamily => '家庭';

  @override
  String get categoryFriends => '朋友';

  @override
  String get categoryBusiness => '商務';

  @override
  String get xlsxExportStylePremium => 'XLSX 匯出樣式（進階）';

  @override
  String get xlsxStyleStandardLight => '標準淺色';

  @override
  String get xlsxStyleDarkMode => '深色模式';

  @override
  String get xlsxStyleCorporateBlue => '企業藍';

  @override
  String get xlsxStyleEmeraldGreen => '祖母綠';

  @override
  String get xlsxStyleMidnightPurple => '午夜紫';

  @override
  String get xlsxStyleOceanTeal => '海洋青綠';

  @override
  String get xlsxStyleRoseGold => '玫瑰金';

  @override
  String get exportContactsDialog =>
      'NetBase 會將 Excel (.xlsx) 檔案儲存到：\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n此檔案包含 Contacts 和 Tags 工作表。';

  @override
  String get importContactsDialog =>
      '從本機 NetBase 資料夾匯入最新的 Excel (.xlsx) 檔案。\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n您也可以手動選擇指定的 XLSX 檔案。';

  @override
  String get exportingContacts => '正在匯出聯絡人...';

  @override
  String get importingContacts => '正在匯入聯絡人...';

  @override
  String contactsExportedTo(Object path) {
    return '聯絡人已匯出到 $path';
  }

  @override
  String exportFailed(Object error) {
    return '匯出失敗：$error';
  }

  @override
  String importFailed(Object error) {
    return '匯入失敗：$error';
  }

  @override
  String get importResults => '匯入結果';

  @override
  String totalContactsProcessed(int count) {
    return '已處理聯絡人總數：$count';
  }

  @override
  String successfullyImported(int count) {
    return '成功匯入：$count';
  }

  @override
  String errors(int count) {
    return '錯誤：$count';
  }

  @override
  String get errorDetails => '錯誤詳情：';

  @override
  String andMoreErrors(int count) {
    return '... 還有 $count 個錯誤';
  }

  @override
  String importCompleted(int success, int total) {
    return '匯入完成：已匯入 $success/$total 位聯絡人';
  }
}
