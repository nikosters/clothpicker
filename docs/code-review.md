# Code review

Reviewed application code, workflow tests, local storage, authentication, network parsing, and Android configuration on 2026-09-07. Integrated with the newer wardrobe workflows from commit 92c9ead on 2026-09-10.

## Fixed

- Concurrent refreshes now share one request. Token writes and sign-out are serialized, and sign-out invalidates pending authentication results. Signing out deletes only this app's OAuth keys.
- OAuth callback pages no longer expose raw exception details. Responses prohibit caching and referrer forwarding.
- Android cloud backup and device transfer exclude app data, including credentials and wardrobe photos. Release builds no longer use the debug signing identity.
- New clothing photos are copied from picker cache into app documents before saving. Failed database saves remove the copied photo. Choosing, classifying, and saving an image cannot overlap through the UI.
- Reclassification blocks conflicting note saves and deletion, and stops using widget state after disposal.
- Outfit generation preserves function calls and reasoning items before sending tool results, supports multiple tool rounds, and caps rounds and calls. The strict response schema uses an object with a suggestions array and declares all properties required, with nullable layout data. Duplicate item IDs are removed.
- Stream parsing handles CRLF split across network chunks, awaits parsing inside the error handler, preserves authoritative completed output, and rejects failed, incomplete, and truncated responses. Successful streams have a 64 MiB total limit and a 60-second idle timeout.
- Retained upstream Gradle 9.1.0, Android Gradle Plugin 9.0.1, and Kotlin 2.3.21. Pinned the Gradle distribution checksum.

The workflow changes follow the official [function-calling guide](https://developers.openai.com/api/docs/guides/function-calling) and [structured-output guide](https://developers.openai.com/api/docs/guides/structured-outputs). Backup exclusions follow the [Android backup documentation](https://developer.android.com/identity/data/autobackup).

## Validation and limits

- `flutter build apk --debug` passes and produces `build/app/outputs/flutter-apk/app-debug.apk`.
- `flutter analyze` passes.
- `flutter test` passes 62 tests after integration, including device sign-in cancellation and sign-out regressions.
- The initial review queried OSV's batch API for all 124 hosted Pub packages in the pre-integration lockfile. No advisories were returned. This does not cover the expanded upstream dependency set, native Maven dependencies, or undisclosed vulnerabilities.
- No live account login or model inference was performed. The app uses a ChatGPT backend endpoint, so public Responses API documentation alone cannot establish end-to-end compatibility.
- Configure a private release signing key before distributing a release build.
- The photo fix applies to newly saved items. It cannot recover photos already removed from picker cache.
- Existing user edits to analyzer settings, Gradle properties, and the dependency lockfile were preserved.

The integration retains the upstream image store and its import, thumbnail, and deletion tests instead of adding a second photo store. Device-code login now uses the same sign-out invalidation and serialized credential writes as browser login and refresh.
