# Clothpicker

Clothpicker is an Android wardrobe app built with Flutter. It stores clothing
photos and metadata on the device, classifies garments with Codex, and builds
outfits from item IDs already in the local wardrobe.

## Features

- Camera and gallery import, AI classification, optional on-device background removal,
  and manual metadata editing
- Local search, filters, availability states, and wear history
- Generated and saved outfits with feedback, renaming, duplication, and a
  dated planner
- Optional Open-Meteo forecasts, packing capsules, and wardrobe insights
- Passphrase-encrypted backup and restore, storage reporting, and local data
  deletion

## What it uses

- Drift and SQLite for local clothing and outfit data
- App-owned document storage for wardrobe photos
- OpenAI OAuth tokens kept in platform secure storage
- The Codex response endpoint with `gpt-5.6-luna`

The Codex integration uses the ChatGPT Codex backend and its OAuth flow. It does
not accept an OpenAI API key.

## Run it

Install Flutter with a Dart SDK compatible with `pubspec.yaml`, then run:

```sh
flutter pub get
flutter run
```

Open Settings in the app and sign in before classifying clothing or generating
outfits. Browsing, editing, planning, packing, insights, and backups work with
local data without signing in.

Background removal uses Android ML Kit subject segmentation and does not need
an OpenAI sign-in. It requires Android 7 or later and Google Play services.
The first use downloads the model, so an internet connection is needed initially.
Open an item and choose **Redo cutout** to replace older cutouts from the original
photo. **Show original** lets you compare the result.

## Checks

```sh
flutter analyze
flutter test
flutter build apk --debug
```
