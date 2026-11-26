# CraftyBay

A Flutter shoe-shopping app using the [DummyJSON](https://dummyjson.com) API, email OTP login (EmailJS) and local storage.

## Features

- Splash screen and email OTP login (4-digit code, 120s expiry, resend)
- Complete profile form
- Home with banner, search and categories
- Product list and details (color, size, quantity)
- Reviews: view and write
- Cart with checkout (demo) and wishlist
- Cart, wishlist and session saved locally

## Tech Stack

Flutter, `provider`, `http`, `shared_preferences`, DummyJSON, EmailJS

## Setup

1. `flutter create craftybay`
2. Copy `lib/`, `assets/` and `pubspec.yaml` over the new project.
3. In `android/app/src/main/AndroidManifest.xml`, add before `<application>`:
   `<uses-permission android:name="android.permission.INTERNET"/>`
   and set `android:label="CraftyBay"`.
4. `flutter pub get`
5. `dart run flutter_launcher_icons`
6. `flutter run`

## Configuration

- **API:** change the base URL in `lib/core/constants/api_constants.dart`.
- **OTP email:** set EmailJS `serviceId`, `templateId`, `publicKey` in `lib/core/constants/email_config.dart`. If empty, the app shows the OTP on screen (demo mode).

