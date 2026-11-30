// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'NetBase';

  @override
  String get home => 'Koti';

  @override
  String get addContact => 'Lisää yhteystieto';

  @override
  String get editContact => 'Muokkaa yhteystietoa';

  @override
  String get tags => 'Tunnisteet';

  @override
  String get settings => 'Asetukset';

  @override
  String get appearance => 'Ulkoasu';

  @override
  String get language => 'Kieli';

  @override
  String get systemDefault => 'Järjestelmän oletus';

  @override
  String get followsDeviceLanguage => 'Käyttää laitteen kieltä';

  @override
  String get darkMode => 'Tumma tila';

  @override
  String get enabled => 'Käytössä';

  @override
  String get disabled => 'Pois käytöstä';

  @override
  String get xlsxExportStyle => 'XLSX-viennin tyyli';

  @override
  String get premiumAppearance => 'Premium-ulkoasu';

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
  String get connectGoogleDrive => 'Yhdistä Google Drive';

  @override
  String get createBackupAndEnableAutoBackup =>
      'Luo varmuuskopio ja ota automaattinen varmuuskopiointi käyttöön';

  @override
  String get googleDriveError => 'Google Drive -virhe';

  @override
  String get googleDriveConnected => 'Google Drive yhdistetty';

  @override
  String get connectedAccount => 'Yhdistetty tili';

  @override
  String get autoBackup => 'Automaattinen varmuuskopiointi';

  @override
  String get backupNow => 'Varmuuskopioi nyt';

  @override
  String get saveCurrentXlsxToGoogleDrive =>
      'Tallenna nykyinen XLSX Google Driveen';

  @override
  String get restoreFromGoogleDrive => 'Palauta Google Drivesta';

  @override
  String get importNewestXlsxFromGoogleDrive =>
      'Tuo uusin XLSX Google Drivesta';

  @override
  String get disconnectGoogleDrive => 'Katkaise Google Driven yhteys';

  @override
  String get turnsOffAutoBackup =>
      'Poistaa automaattisen varmuuskopioinnin käytöstä tällä laitteella';

  @override
  String get lastDriveWarning => 'Viimeisin Drive-varoitus';

  @override
  String get dataManagement => 'Tietojen hallinta';

  @override
  String get exportContacts => 'Vie yhteystiedot';

  @override
  String get importContacts => 'Tuo yhteystiedot';

  @override
  String get saveXlsxToLocalNetBaseFolder =>
      'Tallenna XLSX paikalliseen NetBase-kansioon';

  @override
  String get importLatestXlsxFromNetBaseFolder =>
      'Tuo uusin XLSX NetBase-kansiosta';

  @override
  String get statistics => 'Tilastot';

  @override
  String get totalContacts => 'Yhteystietoja yhteensä';

  @override
  String get favoriteContacts => 'Suosikkiyhteystiedot';

  @override
  String get totalTags => 'Tunnisteita yhteensä';

  @override
  String get about => 'Tietoja';

  @override
  String get appVersion => 'Sovelluksen versio';

  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get helpAndSupport => 'Ohje ja tuki';

  @override
  String get privacyPolicyBody =>
      'NetBasen tietosuojakäytäntö\n\n1. Tietojen kerääminen\nNetBase tallentaa yhteystietosi paikallisesti laitteellesi. Emme kerää tai lähetä henkilötietojasi ulkoisille palvelimille.\n\n2. Tietojen tallennus\nKaikki yhteystiedot tallennetaan paikallisesti SQLite-tietokantaan. Valinnainen Google Drive -varmuuskopio vaatii nimenomaisen suostumuksesi.\n\n3. Käyttöoikeudet\nSovellus voi pyytää käyttöoikeuksia yhteystietoihin, tallennustilaan ja kameraan, jotta kaikki ominaisuudet toimivat.\n\n4. Kolmannen osapuolen palvelut\nGoogle Drive -integraatio on valinnainen ja noudattaa Googlen tietosuojakäytäntöä.';

  @override
  String get helpAndSupportBody =>
      'NetBase-ohje\n\nAloittaminen:\n• Lisää ensimmäinen yhteystieto napauttamalla +-painiketta\n• Käytä tunnisteita yhteystietojen järjestämiseen kiinnostuksenkohteiden tai ryhmien mukaan\n• Merkitse yhteystieto suosikiksi pyyhkäisemällä vasemmalle\n• Poista yhteystieto pyyhkäisemällä oikealle\n\nOminaisuudet:\n• Hae yhteystietoja nimen, sähköpostin tai puhelinnumeron perusteella\n• Suodata kategorioiden ja tunnisteiden mukaan\n• Tumma ja vaalea teema\n• Paikallinen tietojen tallennus yksityisyyden suojaamiseksi\n\nTarvitsetko lisää apua?\nOta yhteyttä: pat.zdziabek@gmail.com';

  @override
  String get cancel => 'Peruuta';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Poista';

  @override
  String get close => 'Sulje';

  @override
  String get edit => 'Muokkaa';

  @override
  String get share => 'Jaa';

  @override
  String get save => 'Tallenna';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get undo => 'Kumoa';

  @override
  String get favorite => 'Suosikki';

  @override
  String get unfavorite => 'Poista suosikeista';

  @override
  String get chooseFile => 'Valitse tiedosto';

  @override
  String get importLatest => 'Tuo uusin';

  @override
  String get export => 'Vie';

  @override
  String get import => 'Tuo';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yhteystietoa',
      one: '1 yhteystieto',
      zero: '0 yhteystietoa',
    );
    return '$_temp0';
  }

  @override
  String get searchContacts => 'Hae yhteystietoja...';

  @override
  String get clearSearch => 'Tyhjennä haku';

  @override
  String get showAllContacts => 'Näytä kaikki yhteystiedot';

  @override
  String get showFavoritesOnly => 'Näytä vain suosikit';

  @override
  String get errorLoadingContacts => 'Virhe yhteystietojen lataamisessa';

  @override
  String get noContactsFound => 'Yhteystietoja ei löytynyt';

  @override
  String get noContactsYet => 'Ei vielä yhteystietoja';

  @override
  String get tryAdjustingFilters => 'Kokeile muuttaa suodattimia';

  @override
  String get addFirstContactToStart =>
      'Lisää ensimmäinen yhteystieto aloittaaksesi';

  @override
  String contactDeleted(Object name) {
    return '$name poistettu';
  }

  @override
  String contactSavedMessage(Object name, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': '$name päivitetty',
        'false': '$name lisätty onnistuneesti',
        'other': '$name tallennettu',
      },
    );
    return '$_temp0';
  }

  @override
  String failedToSaveContactAction(Object error, String isEditing) {
    String _temp0 = intl.Intl.selectLogic(
      isEditing,
      {
        'true': 'Yhteystiedon päivittäminen epäonnistui: $error',
        'false': 'Yhteystiedon lisääminen epäonnistui: $error',
        'other': 'Yhteystiedon tallentaminen epäonnistui: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get basicInformation => 'Perustiedot';

  @override
  String get contactInformation => 'Yhteystiedot';

  @override
  String get socialMedia => 'Sosiaalinen media';

  @override
  String get noSocialLinksAdded => 'Sosiaalisen median linkkejä ei ole lisätty';

  @override
  String get addSocialLink => 'Lisää sosiaalisen median linkki';

  @override
  String get editSocialLink => 'Muokkaa sosiaalisen median linkkiä';

  @override
  String get platform => 'Alusta';

  @override
  String get customPlatformName => 'Mukautettu alustan nimi';

  @override
  String get profileUrl => 'Profiilin URL';

  @override
  String get urlCannotBeEmpty => 'URL ei voi olla tyhjä';

  @override
  String get other => 'Muu';

  @override
  String get workInformation => 'Työtiedot';

  @override
  String get organization => 'Organisaatio';

  @override
  String get additionalInformation => 'Lisätiedot';

  @override
  String get addToFavorites => 'Lisää suosikkeihin';

  @override
  String get removeFromFavorites => 'Poista suosikeista';

  @override
  String get addedToFavorites => 'Lisätty suosikkeihin';

  @override
  String get removedFromFavorites => 'Poistettu suosikeista';

  @override
  String get copiedToClipboard => 'Kopioitu leikepöydälle';

  @override
  String get contactCopiedToClipboard => 'Yhteystieto kopioitu leikepöydälle';

  @override
  String get firstName => 'Etunimi';

  @override
  String get lastName => 'Sukunimi';

  @override
  String get phone => 'Puhelin';

  @override
  String get email => 'Sähköposti';

  @override
  String get address => 'Osoite';

  @override
  String get website => 'Verkkosivusto';

  @override
  String get company => 'Yritys';

  @override
  String get jobTitle => 'Tehtävänimike';

  @override
  String get category => 'Kategoria';

  @override
  String get categories => 'Kategoriat';

  @override
  String get notes => 'Muistiinpanot';

  @override
  String get saveContact => 'Tallenna yhteystieto';

  @override
  String get saveChanges => 'Tallenna muutokset';

  @override
  String get savingContact => 'Tallennetaan yhteystietoa...';

  @override
  String get savingChanges => 'Tallennetaan muutoksia...';

  @override
  String get firstNameRequired => 'Etunimi on pakollinen';

  @override
  String get invalidEmail => 'Anna kelvollinen sähköpostiosoite';

  @override
  String get invalidWebsite => 'Anna kelvollinen verkkosivusto';

  @override
  String get contactUpdated => 'Yhteystieto päivitetty';

  @override
  String get contactSaved => 'Yhteystieto tallennettu';

  @override
  String get failedToSaveContact => 'Yhteystiedon tallentaminen epäonnistui';

  @override
  String get deleteContact => 'Poista yhteystieto';

  @override
  String confirmDeleteContact(Object name) {
    return 'Haluatko varmasti poistaa yhteystiedon $name?';
  }

  @override
  String get searchTags => 'Hae tunnisteita...';

  @override
  String get createTag => 'Luo tunniste';

  @override
  String get editTag => 'Muokkaa tunnistetta';

  @override
  String get tagName => 'Tunnisteen nimi';

  @override
  String get enterTagName => 'Anna tunnisteen nimi';

  @override
  String get tagNameRequired => 'Tunnisteen nimi on pakollinen';

  @override
  String get tagNameTooLong => 'Tunnisteen nimi voi olla enintään 50 merkkiä';

  @override
  String get color => 'Väri';

  @override
  String get tagPreview => 'Tunnisteen esikatselu';

  @override
  String get update => 'Päivitä';

  @override
  String tagCreated(Object name) {
    return 'Tunniste \"$name\" luotu';
  }

  @override
  String tagUpdated(Object name) {
    return 'Tunniste \"$name\" päivitetty';
  }

  @override
  String tagDeleted(Object name) {
    return 'Tunniste \"$name\" poistettu';
  }

  @override
  String failedToCreateTag(Object error) {
    return 'Tunnisteen luominen epäonnistui: $error';
  }

  @override
  String failedToUpdateTag(Object error) {
    return 'Tunnisteen päivittäminen epäonnistui: $error';
  }

  @override
  String failedToDeleteTag(Object error) {
    return 'Tunnisteen poistaminen epäonnistui: $error';
  }

  @override
  String get deleteTag => 'Poista tunniste';

  @override
  String confirmDeleteTag(Object name) {
    return 'Haluatko varmasti poistaa tunnisteen \"$name\"?';
  }

  @override
  String tagUsedByContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yhteystietoa',
      one: '1 yhteystieto',
    );
    return 'Tätä tunnistetta käyttää $_temp0. Se poistetaan kaikista yhteystiedoista.';
  }

  @override
  String get noTagsYet => 'Ei vielä tunnisteita';

  @override
  String get noTagsFound => 'Tunnisteita ei löytynyt';

  @override
  String get createFirstTag =>
      'Luo ensimmäinen tunniste yhteystietojen järjestämiseen';

  @override
  String get tryDifferentSearch => 'Kokeile toista hakusanaa';

  @override
  String tagContactCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yhteystietoa',
      one: '1 yhteystieto',
      zero: '0 yhteystietoa',
    );
    return '$_temp0';
  }

  @override
  String get searchOrCreateTags => 'Hae tai luo tunnisteita';

  @override
  String get selectedTags => 'Valitut tunnisteet';

  @override
  String get availableTags => 'Saatavilla olevat tunnisteet';

  @override
  String createTagNamed(Object name) {
    return 'Luo \"$name\"';
  }

  @override
  String get categoryPersonal => 'Henkilökohtainen';

  @override
  String get categoryWork => 'Työ';

  @override
  String get categoryFamily => 'Perhe';

  @override
  String get categoryFriends => 'Ystävät';

  @override
  String get categoryBusiness => 'Liiketoiminta';

  @override
  String get xlsxExportStylePremium => 'XLSX-viennin tyyli (premium)';

  @override
  String get xlsxStyleStandardLight => 'Vakio vaalea';

  @override
  String get xlsxStyleDarkMode => 'Tumma tila';

  @override
  String get xlsxStyleCorporateBlue => 'Yrityssininen';

  @override
  String get xlsxStyleEmeraldGreen => 'Smaragdinvihreä';

  @override
  String get xlsxStyleMidnightPurple => 'Keskiyön violetti';

  @override
  String get xlsxStyleOceanTeal => 'Meren teal';

  @override
  String get xlsxStyleRoseGold => 'Ruusukulta';

  @override
  String get exportContactsDialog =>
      'NetBase tallentaa Excel-tiedoston (.xlsx) sijaintiin:\n\nAndroid: Downloads/NetBase\niPhone: Tiedostot > iPhonessani > NetBase > NetBase\n\nTiedosto sisältää taulukot Contacts ja Tags.';

  @override
  String get importContactsDialog =>
      'Tuo uusin Excel-tiedosto (.xlsx) paikallisesta NetBase-kansiosta.\n\nAndroid: Downloads/NetBase\niPhone: Tiedostot > iPhonessani > NetBase > NetBase\n\nVoit myös valita tietyn XLSX-tiedoston manuaalisesti.';

  @override
  String get exportingContacts => 'Viedään yhteystietoja...';

  @override
  String get importingContacts => 'Tuodaan yhteystietoja...';

  @override
  String contactsExportedTo(Object path) {
    return 'Yhteystiedot viety sijaintiin $path';
  }

  @override
  String exportFailed(Object error) {
    return 'Vienti epäonnistui: $error';
  }

  @override
  String importFailed(Object error) {
    return 'Tuonti epäonnistui: $error';
  }

  @override
  String get importResults => 'Tuonnin tulokset';

  @override
  String totalContactsProcessed(int count) {
    return 'Käsiteltyjä yhteystietoja: $count';
  }

  @override
  String successfullyImported(int count) {
    return 'Tuotu onnistuneesti: $count';
  }

  @override
  String errors(int count) {
    return 'Virheet: $count';
  }

  @override
  String get errorDetails => 'Virheen tiedot:';

  @override
  String andMoreErrors(int count) {
    return '... ja vielä $count virhettä';
  }

  @override
  String importCompleted(int success, int total) {
    return 'Tuonti valmis: $success/$total yhteystietoa tuotu';
  }
}
