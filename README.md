<p align="center">
  <img src="assets/images/netbase_icon.png" width="88" height="88" alt="NetBase app icon">
</p>
<h1 align="center">NetBase</h1>
<p align="center">An open-source contact database for your professional network.</p>
<p align="center">
  <a href="#install-on-android">Android</a> ·
  <a href="#install-on-iphone">iPhone</a> ·
  <a href="#build-from-source">Build from source</a> ·
  <a href="LICENSE">MIT License</a>
</p>

I built NetBase because I needed somewhere to remember who I met, where we met, and what we talked about. I use it to keep track of my own network. I’m opening the source so anyone can use it, change it, or build their own version.

## What you can do

- Save contact details and notes after a meeting, event, or introduction.
- Search by name, company, or notes. Organize people with tags, categories, and favorites.
- Export a readable Excel workbook, edit it, and import it back into NetBase.
- Use the community build offline with unlimited contacts and all XLSX styles. Contacts live in a SQLite database on the device.

## Screenshots

<table>
  <tr>
    <th>Contact list</th>
    <th>Contact details</th>
  </tr>
  <tr>
    <td><img src="web/assets/netbase-ios-hero.png" width="270" alt="Searchable NetBase contact list with tagged sample contacts"></td>
    <td><img src="docs/screenshots/contact-detail.png" width="270" alt="Sample NetBase contact with company details and follow-up tags"></td>
  </tr>
</table>

Screenshots use fictional contacts.

## Install on Android

1. On Android 7.0 or later, open [GitHub Releases](https://github.com/PatZda/netbase-networking-database/releases) and download the `netbase-community-*.apk` from the release assets. You can also build an APK locally using the steps below.
2. Open the APK on Android. If Android prompts you, allow the browser or file manager you used to install apps from that source, then tap **Install**.
3. For updates, use the APK from the same release channel. Android verifies that the new APK was signed with the same key.

The GitHub build is free and uses the package ID `com.netbase.app.community`. You can install it alongside the store build. To move contacts between builds, export an XLSX file from the old build and import it in the new one.

## Install on iPhone

You can install NetBase on your own iPhone for free with a Mac, Xcode, and an Apple Account.

1. [Get the source](#build-from-source), run `flutter pub get --enforce-lockfile`, then run `flutter build ios --debug --config-only --no-codesign --dart-define=APP_ENV=community`.
2. Connect and unlock your iPhone. Trust the Mac if prompted. If iOS asks you to enable **Developer Mode**, go to **Settings → Privacy & Security** on the iPhone.
3. Open `ios/Runner.xcworkspace` in Xcode. Sign in under **Xcode → Settings → Accounts**. In the **Runner** target’s **Signing & Capabilities** tab, enable automatic signing, select your **Personal Team**, and enter a unique bundle identifier, for example `com.yourname.netbase`.
4. Select your iPhone as the run destination and press **Run**. With a free Personal Team, the provisioning profile expires after seven days. Run it again from Xcode to renew it. [Apple’s Personal Team documentation](https://developer.apple.com/help/account/basics/about-your-developer-account/)

A simulator build runs on a Mac. Installing on a physical iPhone requires signing for your device.

## Build from source

Install [Flutter](https://docs.flutter.dev/install) and run `flutter doctor`. The app is tested with Flutter 3.41.6. For Android, install Android SDK Platform 36, accept the SDK licenses, and use JDK 17 or 21. For iOS, install Xcode, CocoaPods, and an iOS simulator runtime.

```sh
git clone https://github.com/PatZda/netbase-networking-database.git
cd netbase-networking-database
flutter pub get --enforce-lockfile
```

**Android APK**

```sh
flutter build apk --release --flavor community --no-tree-shake-icons
adb install build/app/outputs/flutter-apk/app-community-release.apk
```

The local APK defaults to the Android development signing key. Use the same signing key for updates to an installed local build. The APK distributed through GitHub uses a dedicated release key.
The build keeps the full icon font so categories saved in the database can load their icons.

**iOS Simulator**

```sh
open -a Simulator
flutter run --dart-define=APP_ENV=community
```

To build a standalone simulator bundle, run `flutter build ios --simulator --debug --dart-define=APP_ENV=community`. The build is written to `build/ios/iphonesimulator/Runner.app`. To use the simulator ZIP from GitHub Releases, unzip it and run `xcrun simctl install booted Runner.app` followed by `xcrun simctl launch booted com.netbase.app.netbase`.

**Checks**

```sh
flutter test
```

The community build uses local storage and XLSX for backup and transfer. The separate store configuration contains optional Google Drive and in-app purchase integration. Firebase Hosting serves the website.

## Roadmap and contributions

Google Play and F-Droid are planned. F-Droid will need a build that meets its [inclusion policy](https://f-droid.org/en/docs/Inclusion_Policy/).

Bug reports, translations, documentation, and pull requests are welcome. When reporting a bug, include the app version, device, and steps to reproduce it. Use sample contacts when sharing screenshots or spreadsheets.

[Open an issue](https://github.com/PatZda/netbase-networking-database/issues) · [Project website](https://netbase.patzdz.com/) · [Privacy policy](https://netbase.patzdz.com/privacy)

## License

NetBase is released under the [MIT License](LICENSE).
