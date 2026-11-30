// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'ホーム';

  @override
  String get addContact => '連絡先を追加';

  @override
  String get editContact => '連絡先を編集';

  @override
  String get tags => 'タグ';

  @override
  String get settings => '設定';

  @override
  String get appearance => '表示';

  @override
  String get language => '言語';

  @override
  String get systemDefault => 'システム設定';

  @override
  String get followsDeviceLanguage => '端末の言語を使用';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get enabled => '有効';

  @override
  String get disabled => '無効';

  @override
  String get xlsxExportStyle => 'XLSXエクスポートのスタイル';

  @override
  String get premiumAppearance => 'プレミアム表示';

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
  String get connectGoogleDrive => 'Google Driveに接続';

  @override
  String get createBackupAndEnableAutoBackup => 'バックアップファイルを作成し、自動バックアップを有効にする';

  @override
  String get googleDriveError => 'Google Driveエラー';

  @override
  String get googleDriveConnected => 'Google Driveに接続済み';

  @override
  String get connectedAccount => '接続中のアカウント';

  @override
  String get autoBackup => '自動バックアップ';

  @override
  String get backupNow => '今すぐバックアップ';

  @override
  String get saveCurrentXlsxToGoogleDrive => '現在のXLSXをGoogle Driveに保存';

  @override
  String get restoreFromGoogleDrive => 'Google Driveから復元';

  @override
  String get importNewestXlsxFromGoogleDrive => 'Google Driveから最新のXLSXをインポート';

  @override
  String get disconnectGoogleDrive => 'Google Driveを切断';

  @override
  String get turnsOffAutoBackup => 'この端末の自動バックアップをオフにします';

  @override
  String get lastDriveWarning => '最後のDrive警告';

  @override
  String get dataManagement => 'データ管理';

  @override
  String get exportContacts => '連絡先をエクスポート';

  @override
  String get importContacts => '連絡先をインポート';

  @override
  String get saveXlsxToLocalNetBaseFolder => 'XLSXを端末内のNetBaseフォルダに保存';

  @override
  String get importLatestXlsxFromNetBaseFolder => 'NetBaseフォルダから最新のXLSXをインポート';

  @override
  String get statistics => '統計';

  @override
  String get totalContacts => '連絡先の合計';

  @override
  String get favoriteContacts => 'お気に入りの連絡先';

  @override
  String get totalTags => 'タグの合計';

  @override
  String get about => 'アプリについて';

  @override
  String get appVersion => 'アプリのバージョン';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'ヘルプとサポート';

  @override
  String get privacyPolicyBody =>
      'NetBaseプライバシーポリシー\n\n1. データ収集\nNetBaseは連絡先情報を端末内に保存します。個人データを収集したり、外部サーバーへ送信したりすることはありません。\n\n2. データ保存\nすべての連絡先データはSQLiteデータベースを使って端末内に保存されます。任意のGoogle Driveバックアップには、明示的な同意が必要です。\n\n3. 権限\nアプリはすべての機能を提供するために、連絡先、ストレージ、カメラへの権限を求める場合があります。\n\n4. サードパーティサービス\nGoogle Drive連携は任意であり、Googleのプライバシーポリシーに従います。';

  @override
  String get helpAndSupportBody =>
      'NetBaseヘルプ\n\nはじめに:\n• +ボタンをタップして最初の連絡先を追加します\n• タグを使って、興味やグループごとに連絡先を整理できます\n• 連絡先を左にスワイプするとお気に入りに追加できます\n• 右にスワイプすると連絡先を削除できます\n\n機能:\n• 名前、メール、電話番号で連絡先を検索\n• カテゴリやタグで絞り込み\n• ダークテーマとライトテーマに対応\n• プライバシーのための端末内データ保存\n\nさらにサポートが必要ですか？\npat.zdziabek@gmail.com までご連絡ください';

  @override
  String get cancel => 'キャンセル';

  @override
  String get ok => 'OK';

  @override
  String get delete => '削除';

  @override
  String get close => '閉じる';

  @override
  String get edit => '編集';

  @override
  String get share => '共有';

  @override
  String get save => '保存';

  @override
  String get retry => '再試行';

  @override
  String get undo => '元に戻す';

  @override
  String get favorite => 'お気に入り';

  @override
  String get unfavorite => 'お気に入りから削除';

  @override
  String get chooseFile => 'ファイルを選択';

  @override
  String get importLatest => '最新をインポート';

  @override
  String get export => 'エクスポート';

  @override
  String get import => 'インポート';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連絡先$count件',
      one: '連絡先1件',
      zero: '連絡先0件',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => '連絡先を検索...';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get showAllContacts => 'すべての連絡先を表示';

  @override
  String get showFavoritesOnly => 'お気に入りのみ表示';

  @override
  String get errorLoadingContacts => '連絡先の読み込みエラー';

  @override
  String get noContactsFound => '連絡先が見つかりません';

  @override
  String get noContactsYet => '連絡先はまだありません';

  @override
  String get tryAdjustingFilters => 'フィルターを調整してみてください';

  @override
  String get addFirstContactToStart => '最初の連絡先を追加して始めましょう';

  @override
  String contactDeleted(Object name) {
    return '$nameを削除しました';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$nameを更新しました',
        'false': '$nameを追加しました',
        'other': '$nameを保存しました',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '連絡先を更新できませんでした: $error',
        'false': '連絡先を追加できませんでした: $error',
        'other': '連絡先を保存できませんでした: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => '基本情報';

  @override
  String get contactInformation => '連絡先情報';

  @override
  String get socialMedia => 'SNS';

  @override
  String get noSocialLinksAdded => 'SNSリンクは追加されていません';

  @override
  String get addSocialLink => 'SNSリンクを追加';

  @override
  String get editSocialLink => 'SNSリンクを編集';

  @override
  String get platform => 'プラットフォーム';

  @override
  String get customPlatformName => 'カスタムプラットフォーム名';

  @override
  String get profileUrl => 'プロフィールURL';

  @override
  String get urlCannotBeEmpty => 'URLは空にできません';

  @override
  String get other => 'その他';

  @override
  String get workInformation => '仕事情報';

  @override
  String get organization => '組織';

  @override
  String get additionalInformation => '追加情報';

  @override
  String get addToFavorites => 'お気に入りに追加';

  @override
  String get removeFromFavorites => 'お気に入りから削除';

  @override
  String get addedToFavorites => 'お気に入りに追加しました';

  @override
  String get removedFromFavorites => 'お気に入りから削除しました';

  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get contactCopiedToClipboard => '連絡先をクリップボードにコピーしました';

  @override
  String get firstName => '名';

  @override
  String get lastName => '姓';

  @override
  String get phone => '電話';

  @override
  String get email => 'メール';

  @override
  String get address => '住所';

  @override
  String get website => 'Webサイト';

  @override
  String get company => '会社';

  @override
  String get jobTitle => '役職';

  @override
  String get category => 'カテゴリ';

  @override
  String get categories => 'カテゴリ';

  @override
  String get notes => 'メモ';

  @override
  String get saveContact => '連絡先を保存';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get savingContact => '連絡先を保存中...';

  @override
  String get savingChanges => '変更を保存中...';

  @override
  String get firstNameRequired => '名は必須です';

  @override
  String get invalidEmail => '有効なメールアドレスを入力してください';

  @override
  String get invalidWebsite => '有効なWebサイトを入力してください';

  @override
  String get contactUpdated => '連絡先を更新しました';

  @override
  String get contactSaved => '連絡先を保存しました';

  @override
  String get failedToSaveContact => '連絡先を保存できませんでした';

  @override
  String get deleteContact => '連絡先を削除';

  @override
  String confirmDeleteContact(Object name) {
    return '$nameを削除してもよろしいですか？';
  }

  @override
  String get searchTags => 'タグを検索...';

  @override
  String get createTag => 'タグを作成';

  @override
  String get editTag => 'タグを編集';

  @override
  String get tagName => 'タグ名';

  @override
  String get enterTagName => 'タグ名を入力';

  @override
  String get tagNameRequired => 'タグ名は必須です';

  @override
  String get tagNameTooLong => 'タグ名は50文字以内にしてください';

  @override
  String get color => '色';

  @override
  String get tagPreview => 'タグのプレビュー';

  @override
  String get update => '更新';

  @override
  String tagCreated(Object name) {
    return 'タグ「$name」を作成しました';
  }

  @override
  String tagUpdated(Object name) {
    return 'タグ「$name」を更新しました';
  }

  @override
  String tagDeleted(Object name) {
    return 'タグ「$name」を削除しました';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'タグを作成できませんでした: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'タグを更新できませんでした: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'タグを削除できませんでした: $error';
  }

  @override
  String get deleteTag => 'タグを削除';

  @override
  String confirmDeleteTag(Object name) {
    return '「$name」を削除してもよろしいですか？';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の連絡先',
      one: '1件の連絡先',
    );
    return 'このタグは$_temp0で使用されています。すべての連絡先から削除されます。';
  }

  @override
  String get noTagsYet => 'タグはまだありません';

  @override
  String get noTagsFound => 'タグが見つかりません';

  @override
  String get createFirstTag => '最初のタグを作成して連絡先を整理しましょう';

  @override
  String get tryDifferentSearch => '別の検索語を試してください';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連絡先$count件',
      one: '連絡先1件',
      zero: '連絡先0件',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'タグを検索または作成';

  @override
  String get selectedTags => '選択中のタグ';

  @override
  String get availableTags => '利用可能なタグ';

  @override
  String createTagNamed(Object name) {
    return '「$name」を作成';
  }

  @override
  String get categoryPersonal => '個人';

  @override
  String get categoryWork => '仕事';

  @override
  String get categoryFamily => '家族';

  @override
  String get categoryFriends => '友人';

  @override
  String get categoryBusiness => 'ビジネス';

  @override
  String get xlsxExportStylePremium => 'XLSXエクスポートのスタイル（プレミアム）';

  @override
  String get xlsxStyleStandardLight => '標準ライト';

  @override
  String get xlsxStyleDarkMode => 'ダークモード';

  @override
  String get xlsxStyleCorporateBlue => 'コーポレートブルー';

  @override
  String get xlsxStyleEmeraldGreen => 'エメラルドグリーン';

  @override
  String get xlsxStyleMidnightPurple => 'ミッドナイトパープル';

  @override
  String get xlsxStyleOceanTeal => 'オーシャンティール';

  @override
  String get xlsxStyleRoseGold => 'ローズゴールド';

  @override
  String get exportContactsDialog =>
      'NetBaseはExcel（.xlsx）ファイルを次の場所に保存します:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\nファイルにはContactsとTagsのシートが含まれます。';

  @override
  String get importContactsDialog =>
      '端末内のNetBaseフォルダから最新のExcel（.xlsx）ファイルをインポートします。\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n特定のXLSXファイルを手動で選択することもできます。';

  @override
  String get exportingContacts => '連絡先をエクスポート中...';

  @override
  String get importingContacts => '連絡先をインポート中...';

  @override
  String contactsExportedTo(Object path) {
    return '連絡先を$pathにエクスポートしました';
  }

  @override
  String exportFailed(Object error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String importFailed(Object error) {
    return 'インポートに失敗しました: $error';
  }

  @override
  String get importResults => 'インポート結果';

  @override
  String totalContactsProcessed(int count) {
    return '処理した連絡先の合計: $count';
  }

  @override
  String successfullyImported(int count) {
    return '正常にインポート: $count';
  }

  @override
  String errors(int count) {
    return 'エラー: $count';
  }

  @override
  String get errorDetails => 'エラー詳細:';

  @override
  String andMoreErrors(int count) {
    return '...さらに$count件のエラー';
  }

  @override
  String importCompleted(int success, int total) {
    return 'インポート完了: $success/$total件の連絡先をインポートしました';
  }
}
