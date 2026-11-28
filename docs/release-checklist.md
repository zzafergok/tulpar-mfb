# Release Checklist

Complete the following before publishing to any app store.

## Android

- [ ] Update `applicationId` in `android/app/build.gradle.kts`
- [ ] Create `android/key.properties` and configure release keystore values
- [ ] Update `android:label` in `android/app/src/main/AndroidManifest.xml`
- [ ] Replace template deep link hosts and schemes in product flavors
- [ ] Verify `development`, `staging`, and `production` flavors build

## iOS

- [ ] Update `CFBundleDisplayName` and `CFBundleName` in `ios/Runner/Info.plist`
- [ ] Set correct bundle identifier in Xcode project settings
- [ ] Configure signing certificate and provisioning profile
- [ ] Replace template URL schemes and Associated Domains with product values
- [ ] Verify `development`, `staging`, and `production` shared schemes

## macOS

- [ ] Update `PRODUCT_NAME` and `PRODUCT_BUNDLE_IDENTIFIER` in `macos/Runner/Configs/AppInfo.xcconfig`

## Linux

- [ ] Update `BINARY_NAME` and `APPLICATION_ID` in `linux/CMakeLists.txt`

## Web

- [ ] Update `name`, `short_name`, and `description` in `web/manifest.json`
- [ ] Update `<title>` in `web/index.html`

## General

- [ ] Set correct version and build number in `pubspec.yaml`
- [ ] Replace all placeholder assets (icons, splash screens)
- [ ] Verify `AppConfig.forFlavor(Flavor.production)` points to the correct API base URL
- [ ] Configure Firebase Crashlytics and Analytics policies
- [ ] Replace template iOS permission usage descriptions with product copy
- [ ] Run `make quality`
- [ ] Run `flutter test integration_test`
