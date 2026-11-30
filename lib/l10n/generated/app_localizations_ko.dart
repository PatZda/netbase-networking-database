// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => '홈';

  @override
  String get addContact => '연락처 추가';

  @override
  String get editContact => '연락처 편집';

  @override
  String get tags => '태그';

  @override
  String get settings => '설정';

  @override
  String get appearance => '화면 표시';

  @override
  String get language => '언어';

  @override
  String get systemDefault => '시스템 기본값';

  @override
  String get followsDeviceLanguage => '기기 언어 사용';

  @override
  String get darkMode => '다크 모드';

  @override
  String get enabled => '사용';

  @override
  String get disabled => '사용 안 함';

  @override
  String get xlsxExportStyle => 'XLSX 내보내기 스타일';

  @override
  String get premiumAppearance => '프리미엄 화면 표시';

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
  String get connectGoogleDrive => 'Google Drive 연결';

  @override
  String get createBackupAndEnableAutoBackup => '백업 파일을 만들고 자동 백업 켜기';

  @override
  String get googleDriveError => 'Google Drive 오류';

  @override
  String get googleDriveConnected => 'Google Drive 연결됨';

  @override
  String get connectedAccount => '연결된 계정';

  @override
  String get autoBackup => '자동 백업';

  @override
  String get backupNow => '지금 백업';

  @override
  String get saveCurrentXlsxToGoogleDrive => '현재 XLSX를 Google Drive에 저장';

  @override
  String get restoreFromGoogleDrive => 'Google Drive에서 복원';

  @override
  String get importNewestXlsxFromGoogleDrive => 'Google Drive에서 최신 XLSX 가져오기';

  @override
  String get disconnectGoogleDrive => 'Google Drive 연결 해제';

  @override
  String get turnsOffAutoBackup => '이 기기에서 자동 백업을 끕니다';

  @override
  String get lastDriveWarning => '마지막 Drive 경고';

  @override
  String get dataManagement => '데이터 관리';

  @override
  String get exportContacts => '연락처 내보내기';

  @override
  String get importContacts => '연락처 가져오기';

  @override
  String get saveXlsxToLocalNetBaseFolder => 'XLSX를 기기의 NetBase 폴더에 저장';

  @override
  String get importLatestXlsxFromNetBaseFolder => 'NetBase 폴더에서 최신 XLSX 가져오기';

  @override
  String get statistics => '통계';

  @override
  String get totalContacts => '전체 연락처';

  @override
  String get favoriteContacts => '즐겨찾기 연락처';

  @override
  String get totalTags => '전체 태그';

  @override
  String get about => '앱 정보';

  @override
  String get appVersion => '앱 버전';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => '도움말 및 지원';

  @override
  String get privacyPolicyBody =>
      'NetBase 개인정보 처리방침\n\n1. 데이터 수집\nNetBase는 연락처 정보를 사용자의 기기에 로컬로 저장합니다. 개인 데이터를 수집하거나 외부 서버로 전송하지 않습니다.\n\n2. 데이터 저장\n모든 연락처 데이터는 SQLite 데이터베이스를 사용해 로컬에 저장됩니다. 선택 사항인 Google Drive 백업에는 사용자의 명시적인 동의가 필요합니다.\n\n3. 권한\n앱은 전체 기능을 제공하기 위해 연락처, 저장소, 카메라 권한을 요청할 수 있습니다.\n\n4. 타사 서비스\nGoogle Drive 연동은 선택 사항이며 Google의 개인정보 처리방침을 따릅니다.';

  @override
  String get helpAndSupportBody =>
      'NetBase 도움말\n\n시작하기:\n• + 버튼을 눌러 첫 연락처를 추가하세요\n• 태그를 사용해 관심사나 그룹별로 연락처를 정리하세요\n• 연락처를 왼쪽으로 밀면 즐겨찾기로 표시할 수 있습니다\n• 오른쪽으로 밀면 연락처를 삭제할 수 있습니다\n\n기능:\n• 이름, 이메일 또는 전화번호로 연락처 검색\n• 카테고리와 태그로 필터링\n• 다크/라이트 테마 지원\n• 개인정보 보호를 위한 로컬 데이터 저장\n\n더 도움이 필요하신가요?\npat.zdziabek@gmail.com 으로 문의하세요';

  @override
  String get cancel => '취소';

  @override
  String get ok => '확인';

  @override
  String get delete => '삭제';

  @override
  String get close => '닫기';

  @override
  String get edit => '편집';

  @override
  String get share => '공유';

  @override
  String get save => '저장';

  @override
  String get retry => '다시 시도';

  @override
  String get undo => '실행 취소';

  @override
  String get favorite => '즐겨찾기';

  @override
  String get unfavorite => '즐겨찾기 해제';

  @override
  String get chooseFile => '파일 선택';

  @override
  String get importLatest => '최신 파일 가져오기';

  @override
  String get export => '내보내기';

  @override
  String get import => '가져오기';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연락처 $count개',
      one: '연락처 1개',
      zero: '연락처 0개',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => '연락처 검색...';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get showAllContacts => '모든 연락처 보기';

  @override
  String get showFavoritesOnly => '즐겨찾기만 보기';

  @override
  String get errorLoadingContacts => '연락처를 불러오는 중 오류가 발생했습니다';

  @override
  String get noContactsFound => '연락처를 찾을 수 없습니다';

  @override
  String get noContactsYet => '아직 연락처가 없습니다';

  @override
  String get tryAdjustingFilters => '필터를 조정해 보세요';

  @override
  String get addFirstContactToStart => '첫 연락처를 추가해 시작하세요';

  @override
  String contactDeleted(Object name) {
    return '$name 삭제됨';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name 업데이트됨',
        'false': '$name 추가됨',
        'other': '$name 저장됨',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '연락처를 업데이트하지 못했습니다: $error',
        'false': '연락처를 추가하지 못했습니다: $error',
        'other': '연락처를 저장하지 못했습니다: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => '기본 정보';

  @override
  String get contactInformation => '연락처 정보';

  @override
  String get socialMedia => '소셜 미디어';

  @override
  String get noSocialLinksAdded => '추가된 소셜 링크가 없습니다';

  @override
  String get addSocialLink => '소셜 링크 추가';

  @override
  String get editSocialLink => '소셜 링크 편집';

  @override
  String get platform => '플랫폼';

  @override
  String get customPlatformName => '사용자 지정 플랫폼 이름';

  @override
  String get profileUrl => '프로필 URL';

  @override
  String get urlCannotBeEmpty => 'URL은 비워 둘 수 없습니다';

  @override
  String get other => '기타';

  @override
  String get workInformation => '업무 정보';

  @override
  String get organization => '조직';

  @override
  String get additionalInformation => '추가 정보';

  @override
  String get addToFavorites => '즐겨찾기에 추가';

  @override
  String get removeFromFavorites => '즐겨찾기에서 제거';

  @override
  String get addedToFavorites => '즐겨찾기에 추가됨';

  @override
  String get removedFromFavorites => '즐겨찾기에서 제거됨';

  @override
  String get copiedToClipboard => '클립보드에 복사됨';

  @override
  String get contactCopiedToClipboard => '연락처가 클립보드에 복사됨';

  @override
  String get firstName => '이름';

  @override
  String get lastName => '성';

  @override
  String get phone => '전화';

  @override
  String get email => '이메일';

  @override
  String get address => '주소';

  @override
  String get website => '웹사이트';

  @override
  String get company => '회사';

  @override
  String get jobTitle => '직함';

  @override
  String get category => '카테고리';

  @override
  String get categories => '카테고리';

  @override
  String get notes => '메모';

  @override
  String get saveContact => '연락처 저장';

  @override
  String get saveChanges => '변경사항 저장';

  @override
  String get savingContact => '연락처 저장 중...';

  @override
  String get savingChanges => '변경사항 저장 중...';

  @override
  String get firstNameRequired => '이름은 필수입니다';

  @override
  String get invalidEmail => '유효한 이메일을 입력하세요';

  @override
  String get invalidWebsite => '유효한 웹사이트를 입력하세요';

  @override
  String get contactUpdated => '연락처가 업데이트됨';

  @override
  String get contactSaved => '연락처가 저장됨';

  @override
  String get failedToSaveContact => '연락처를 저장하지 못했습니다';

  @override
  String get deleteContact => '연락처 삭제';

  @override
  String confirmDeleteContact(Object name) {
    return '$name을(를) 삭제하시겠습니까?';
  }

  @override
  String get searchTags => '태그 검색...';

  @override
  String get createTag => '태그 만들기';

  @override
  String get editTag => '태그 편집';

  @override
  String get tagName => '태그 이름';

  @override
  String get enterTagName => '태그 이름 입력';

  @override
  String get tagNameRequired => '태그 이름은 필수입니다';

  @override
  String get tagNameTooLong => '태그 이름은 50자 이하여야 합니다';

  @override
  String get color => '색상';

  @override
  String get tagPreview => '태그 미리보기';

  @override
  String get update => '업데이트';

  @override
  String tagCreated(Object name) {
    return '태그 \"$name\" 생성됨';
  }

  @override
  String tagUpdated(Object name) {
    return '태그 \"$name\" 업데이트됨';
  }

  @override
  String tagDeleted(Object name) {
    return '태그 \"$name\" 삭제됨';
  }

  @override
  String failedToCreateTag(Object error) {
    return '태그를 만들지 못했습니다: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return '태그를 업데이트하지 못했습니다: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return '태그를 삭제하지 못했습니다: $error';
  }

  @override
  String get deleteTag => '태그 삭제';

  @override
  String confirmDeleteTag(Object name) {
    return '\"$name\" 태그를 삭제하시겠습니까?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연락처 $count개',
      one: '연락처 1개',
    );
    return '이 태그는 $_temp0에서 사용 중입니다. 모든 연락처에서 제거됩니다.';
  }

  @override
  String get noTagsYet => '아직 태그가 없습니다';

  @override
  String get noTagsFound => '태그를 찾을 수 없습니다';

  @override
  String get createFirstTag => '첫 태그를 만들어 연락처를 정리하세요';

  @override
  String get tryDifferentSearch => '다른 검색어를 입력해 보세요';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연락처 $count개',
      one: '연락처 1개',
      zero: '연락처 0개',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => '태그 검색 또는 만들기';

  @override
  String get selectedTags => '선택한 태그';

  @override
  String get availableTags => '사용 가능한 태그';

  @override
  String createTagNamed(Object name) {
    return '\"$name\" 만들기';
  }

  @override
  String get categoryPersonal => '개인';

  @override
  String get categoryWork => '업무';

  @override
  String get categoryFamily => '가족';

  @override
  String get categoryFriends => '친구';

  @override
  String get categoryBusiness => '비즈니스';

  @override
  String get xlsxExportStylePremium => 'XLSX 내보내기 스타일(프리미엄)';

  @override
  String get xlsxStyleStandardLight => '기본 라이트';

  @override
  String get xlsxStyleDarkMode => '다크 모드';

  @override
  String get xlsxStyleCorporateBlue => '코퍼레이트 블루';

  @override
  String get xlsxStyleEmeraldGreen => '에메랄드 그린';

  @override
  String get xlsxStyleMidnightPurple => '미드나이트 퍼플';

  @override
  String get xlsxStyleOceanTeal => '오션 틸';

  @override
  String get xlsxStyleRoseGold => '로즈 골드';

  @override
  String get exportContactsDialog =>
      'NetBase가 Excel(.xlsx) 파일을 다음 위치에 저장합니다:\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n파일에는 Contacts 및 Tags 시트가 포함됩니다.';

  @override
  String get importContactsDialog =>
      '기기의 NetBase 폴더에서 최신 Excel(.xlsx) 파일을 가져옵니다.\n\nAndroid: Downloads/NetBase\niPhone: Files > On My iPhone > NetBase > NetBase\n\n특정 XLSX 파일을 직접 선택할 수도 있습니다.';

  @override
  String get exportingContacts => '연락처 내보내는 중...';

  @override
  String get importingContacts => '연락처 가져오는 중...';

  @override
  String contactsExportedTo(Object path) {
    return '연락처를 $path(으)로 내보냈습니다';
  }

  @override
  String exportFailed(Object error) {
    return '내보내기 실패: $error';
  }

  @override
  String importFailed(Object error) {
    return '가져오기 실패: $error';
  }

  @override
  String get importResults => '가져오기 결과';

  @override
  String totalContactsProcessed(int count) {
    return '처리한 연락처 합계: $count';
  }

  @override
  String successfullyImported(int count) {
    return '성공적으로 가져옴: $count';
  }

  @override
  String errors(int count) {
    return '오류: $count';
  }

  @override
  String get errorDetails => '오류 세부정보:';

  @override
  String andMoreErrors(int count) {
    return '... 외 $count개 오류';
  }

  @override
  String importCompleted(int success, int total) {
    return '가져오기 완료: $success/$total개 연락처를 가져왔습니다';
  }
}
