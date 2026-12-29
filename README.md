# Clothpicker

Clothpicker is an Android wardrobe app built with Flutter. It stores clothing
photos and metadata on the device, classifies garments with ChatGPT, and builds
outfits from item IDs already in the local wardrobe.

## Features

- Photo grid with category shortcuts, camera and gallery import, AI
  classification, optional background removal, and manual metadata editing
- Optional fit photos, personal fit notes, and fit-aware outfit suggestions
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
- The public OpenAI Responses API, using the signed-in account’s ChatGPT plan

## Sign in with ChatGPT

Choose **Settings → Continue with ChatGPT**. Keep Clothpicker running, approve
plan usage in the phone’s browser, then return to the app. If you skipped that
permission, choose **Enable ChatGPT plan usage**. The previous Codex login
requires a new sign-in. You can switch accounts or workspaces in Settings.

This local app uses OpenAI’s [registration and sign-in flow](https://developers.openai.com/siwc/token-sharing-open-source/sign-in)
with a per-installation host ID, a loopback callback, PKCE and signed ID token
verification. There is no API key or server to configure. Sign-out clears the
current session and retains the account registration for future sign-ins.
You can [manage usage in ChatGPT](https://chatgpt.com/settings/usage).

## Run it

Install Flutter with a Dart SDK compatible with `pubspec.yaml`, then run:

```sh
flutter pub get
flutter run
```

Open Settings in the app and sign in before classifying clothing or generating
outfits. Browsing, editing, planning, packing, insights, and backups work with
local data without signing in.

## Fit and photos

Tap **+** to add an item. Use **Add a fit photo** for a separate picture of
yourself wearing it, then **Classify and analyze fit**. For a saved garment,
open **Edit details and fit**, choose a photo, tap **Analyze fit**, then
**Save**. You can also save fit notes or edit a saved item without AI.

Classification and fit analysis send the item photo, any attached fit photo
and AI notes to OpenAI. [ChatGPT plan usage excludes image generation](https://developers.openai.com/siwc/token-sharing-open-source/preview-limitations).
New cutouts use Android ML Kit subject segmentation on the device. It needs
Google Play services and an internet connection for the first model download.
Choose **Show original** to compare photos. **Redo cutout** asks before
replacing a saved or imported cutout.
Outfit suggestions use text, including fit notes and estimates, with personal
notes taking priority. Estimates describe visible fit and cannot establish
measurements or comfort.

Fit photos stay out of the wardrobe grid. They are saved with the item on the
device and included in encrypted backups. Removing or replacing the photo
clears its estimate when you save. It leaves your original gallery file,
manual notes and previously exported backups alone.

Clothpicker uses the account’s [model catalog and streaming Responses API](https://developers.openai.com/siwc/token-sharing-open-source/models-and-inference).
It prefers `gpt-6.3-astra` and falls back to the first listed model that
accepts images when the preferred model is unavailable. Override the preference with
`--dart-define=CLOTHPICKER_MODEL=<model-id>`. The selected model needs
image input, tool calling and structured output support.

## Import clothing

In **Settings → Import clothing**, enter the backup passphrase and select a
`.clothpicker` file. This adds new clothing and linked photos. For matching IDs,
it fills in missing cutouts and leaves existing or in-progress cutouts alone.
Local edits, saved outfits, history and settings are preserved.
Importing clothing does not start background removal.

**Restore encrypted backup** replaces the entire wardrobe, including outfits
and settings. Export a backup first if you want to keep a copy.

## Checks

```sh
flutter analyze
flutter test
flutter build apk --debug
```

## Android releases

Download the signed APK from [GitHub Releases](https://github.com/nikosters/clothpicker/releases/latest).
Android requires the same signing certificate for updates. If you have a
debug build, export an encrypted backup and keep the passphrase somewhere
safe before changing to the release build. Uninstalling clears local data.

To build an update, use the original PKCS12 keystore with alias `clothpicker`.
Gradle reads `clothpicker.p12` and a single-line `password` file from
`~/.android/clothpicker-release/` or the directory set in
`CLOTHPICKER_SIGNING_DIR`. Keep both files outside the checkout, restrict
access to the build user, and back them up securely.

Increment the version and build number in `pubspec.yaml`, then run the checks
above and `flutter build apk --release`. Verify the certificate with
`apksigner verify --print-certs build/app/outputs/flutter-apk/app-release.apk`
before attaching the APK to the matching GitHub release.
