# plsgiveme1euro Implementation Plan

> **For Claude:** Executed directly in-session (batch execution), same session that wrote this plan.

**Goal:** Build a production-ready Android Flutter app "Please, give me 1 euro" with a cute landing page, a 1 EUR consumable donation purchase with a rotating thank-you letter, and a 2 EUR non-consumable Wall of Fame lifetime placement.

**Architecture:** Pragmatic flat structure mirroring `D:\github\job-pack\mobile` (NOT flutter-craft's default Freezed/Drift/Riverpod Clean Architecture — overridden by this repo's CLAUDE.md "no over-engineering" rule and explicit user instruction to reuse job-pack's proven patterns).

```
lib/
  config/       app_config.dart, product_ids.dart, theme.dart
  models/       purchase_result.dart, wall_of_fame_entry.dart
  services/     user_identity.dart, profanity_filter.dart, username_validator.dart,
                thank_you_letter_service.dart, wall_of_fame_repository.dart, billing_service.dart
  widgets/      wishlist_card.dart, wall_of_fame_cta_card.dart, thank_you_letter_sheet.dart, cute_button.dart
  screens/      landing_screen.dart, wall_of_fame_screen.dart
  main.dart
```

State management: `provider` (ChangeNotifier + Consumer/ChangeNotifierProvider), same as job-pack. No BLoC/Riverpod/get_it/injectable/Freezed/Drift.

**Dependencies to add** (on top of `flutter create` defaults):
```bash
flutter pub add in_app_purchase
flutter pub add shared_preferences
flutter pub add provider
flutter pub add google_fonts
```

**Backend:** none deployed. `WallOfFameRepository` is an abstract class with a `LocalWallOfFameRepository` (SharedPreferences-backed) default implementation, shaped so a future `RemoteWallOfFameRepository` hitting `GET /api/wall-of-fame` / `POST /api/wall-of-fame/claim` / `POST /api/purchases/verify` can be swapped in without touching UI. This mirrors job-pack's `ServiceLocator` mock/real switch.

---

## Task 1: pubspec dependencies + app metadata

**Files:** Modify `pubspec.yaml`

Add the 4 packages above. Set `name: plsgiveme1euro`, `description: A cute app to say thank you for a euro.`

**Verification:** `flutter pub get` succeeds.

---

## Task 2: Config layer

**Files:**
- Create `lib/config/product_ids.dart` — centralized product ID constants:
  - `donationOneEuro = 'donation_1_euro'` (consumable)
  - `wallOfFameLifetime = 'wall_of_fame_lifetime_2_euro'` (non-consumable)
  - `allProductIds` set
- Create `lib/config/app_config.dart` — `appName`, `useMockWallOfFame` (bool, defaults true since no backend), `baseUrl` (String.fromEnvironment, unused today but present for future API swap)
- Create `lib/config/theme.dart` — cute/bright `ThemeData`: seed color a warm pink/purple, `google_fonts` rounded display font (Baloo2/Fredoka-style via `GoogleFonts.baloo2TextTheme` or similar available family), fully rounded buttons/cards (20-24px radius), Material 3.

**Verification:** `flutter analyze lib/config/`

---

## Task 3: Models

**Files:**
- Create `lib/models/wall_of_fame_entry.dart` — `WallOfFameEntry { username, claimedAt }` with `toJson`/`fromJson`.
- Create `lib/models/purchase_result.dart` — `PurchaseResult { productId, success, error }` plain class returned by BillingService calls, used by UI to show snackbars.

**Verification:** `flutter analyze lib/models/`

---

## Task 4: UserIdentity service (device/user id)

**Files:** Create `lib/services/user_identity.dart`

Singleton, `load()` reads/creates a UUID stored in SharedPreferences (`app_device_id`), matches job-pack's `UserIdentity` pattern minus the unused `userId` split (job-pack has no proven safe way to get a display name/email from Play Billing, so per user's own instructions we fall back to `"friend"` for personalization — no display-name field needed here).

**Verification:** `flutter analyze lib/services/user_identity.dart`

---

## Task 5: ProfanityFilter + UsernameValidator services

**Files:**
- Create `lib/services/profanity_filter.dart` — local placeholder blocklist (small hardcoded `Set<String>` of common obvious slurs/profanity, lowercase word-boundary match against normalized username), `bool isClean(String username)`.
- Create `lib/services/username_validator.dart` — pure function `String? validate(String raw)` returning a user-friendly error message or `null` if valid: trims, checks 3-20 chars, regex `^[a-zA-Z0-9_\- ]+$`, calls ProfanityFilter.

**Verification:** unit-testable pure functions — covered in Task 12.

---

## Task 6: ThankYouLetterService

**Files:** Create `lib/services/thank_you_letter_service.dart`

- `static const List<String> _templates` — **all 25** thank-you letter templates (English, motivational/emotional/funny/warm/short/positive, each containing a `{name}` placeholder), written out in full in this file (see execution note below — content authored directly in source, not duplicated in this plan doc to avoid maintaining two copies).
- `Future<String> nextLetter(String displayName)`:
  - loads `used_letter_indices` (`List<int>`, SharedPreferences, JSON-encoded) 
  - if `used.length >= _templates.length`, reset `used = []`
  - picks a random index from `{0..24} \ used`
  - appends index to `used`, persists
  - returns template with `{name}` replaced by `displayName` (or `'friend'` if blank)

**Verification:** `flutter analyze lib/services/thank_you_letter_service.dart`; unit test in Task 12.

---

## Task 7: WallOfFameRepository (abstract + local impl)

**Files:** Create `lib/services/wall_of_fame_repository.dart`

```dart
abstract class WallOfFameRepository {
  Future<List<WallOfFameEntry>> fetchEntries();
  Future<bool> nameExists(String username);
  Future<void> claim({
    required String username,
    required String productId,
    String? purchaseToken,
  });
}

class LocalWallOfFameRepository implements WallOfFameRepository {
  // SharedPreferences-backed JSON list under 'wall_of_fame_entries'
}
```
`claim()` appends a `WallOfFameEntry(username, DateTime.now())` and persists — this is the swap point for a future `RemoteWallOfFameRepository` calling `POST /api/wall-of-fame/claim` with `{username, productId, purchaseToken, platform: 'android', timestamp}`.

**Verification:** `flutter analyze lib/services/wall_of_fame_repository.dart`; unit test in Task 12.

---

## Task 8: BillingService

**Files:** Create `lib/services/billing_service.dart`

`ChangeNotifier` singleton modeled directly on job-pack's `BillingService` (`D:\github\job-pack\mobile\lib\services\billing_service.dart`) with these changes:
- Product set = `ProductIds.allProductIds` (donation consumable + wall-of-fame non-consumable).
- `purchase(productId)` dispatches to `_iap.buyConsumable(purchaseParam: param)` when `productId == ProductIds.donationOneEuro`, else `_iap.buyNonConsumable(...)`.
- `_onPurchaseUpdate`: on `purchased`/`restored` for the non-consumable product, persist an `owns_wall_of_fame` flag to SharedPreferences (fast local entitlement cache — no backend to verify against). On `purchased` for the consumable, no persistence needed (each purchase is a fresh donation).
- Expose `Stream<String> get purchaseSuccess` (a `StreamController<String>` broadcasting the productId on each successful purchase) so the landing screen can react (show thank-you letter / unlock wall-of-fame username box) without polling `state`.
- No backend verification call (no backend deployed) — `_verifyWithBackend` step is simply omitted; purchases are trusted directly from the platform purchase stream, which is the standard client-only pattern Google's own `in_app_purchase` samples use before a backend exists.
- `Future<bool> get ownsWallOfFame` reads the persisted flag, used at startup + after `restorePurchases()`.

**Verification:** `flutter analyze lib/services/billing_service.dart`

---

## Task 9: Widgets

**Files:**
- Create `lib/widgets/cute_button.dart` — reusable big rounded gradient `ElevatedButton`-style CTA with loading spinner state (used for both purchase buttons).
- Create `lib/widgets/wishlist_card.dart` — cute card/list rendering the 4 fixed wishlist items (Keep my kids to a good school / Own a small house / Buy an EV car / GTA VI) each with a playful emoji/icon.
- Create `lib/widgets/wall_of_fame_cta_card.dart` — card with username `TextField`, inline validation error text, `CuteButton` wired to the 2 EUR purchase, and a text button/link to open `WallOfFameScreen`. Accepts callbacks (`onSubmit(username)`, `onOpenWallOfFame`) — no direct service coupling, so it's a dumb widget testable in isolation.

**Verification:** `flutter analyze lib/widgets/`

---

## Task 10: Screens

**Files:**
- Create `lib/screens/landing_screen.dart` — `StatefulWidget`, wires `BillingService` (via `Consumer`/`context.watch`), `ThankYouLetterService`, `WallOfFameRepository`, `UsernameValidator`. Renders: title "Please, give me 1 euro", subtitle, `CuteButton` "Send 1 euro" → `billing.purchase(ProductIds.donationOneEuro)`; on `purchaseSuccess` stream event for that id, awaits `ThankYouLetterService.nextLetter(displayName: 'friend')` and shows it in a modal bottom sheet (`ThankYouLetterSheet`). Below: `WishlistCard`, then `WallOfFameCtaCard` wired to validate + purchase `ProductIds.wallOfFameLifetime`; on purchase success calls `WallOfFameRepository.claim(...)`. Handles "already purchased wall of fame" state (hide input, show confirmation) via `billing.ownsWallOfFame`.
- Create `lib/screens/wall_of_fame_screen.dart` — `StatefulWidget` with loading/empty/error/loaded states, pull-to-refresh, retry button, grid/list of names from `WallOfFameRepository.fetchEntries()`.
- Create `lib/widgets/thank_you_letter_sheet.dart` — simple modal bottom sheet widget displaying the letter text with a cute close button.

**Verification:** `flutter analyze lib/screens/`

---

## Task 11: main.dart wiring + Android manifest

**Files:**
- Modify `lib/main.dart` — `WidgetsFlutterBinding.ensureInitialized()`, `await UserIdentity().load()`, `BillingService().initialize()`, `MaterialApp` with `theme: AppTheme.light`, `home: LandingScreen()`, route `/wall-of-fame` → `WallOfFameScreen`.
- Modify `android/app/src/main/AndroidManifest.xml` — add `<uses-permission android:name="android.permission.INTERNET"/>` (future API calls) and `<uses-permission android:name="com.android.vending.BILLING"/>` (explicit, though the in_app_purchase Android plugin manifest-merges this automatically — being explicit matches job-pack's care around billing permissions and avoids relying solely on merge behavior).
- Verify `android/app/build.gradle.kts` `applicationId` is `com.ionutc19.plsgiveme1euro` (already set by `flutter create`), `compileSdk`/`targetSdk` default from Flutter tooling (36) — no changes needed unless `flutter analyze`/build surfaces an issue.

**Verification:** `flutter analyze` (whole project), `flutter pub get`.

---

## Task 12: Tests

**Files:**
- Create `test/services/username_validator_test.dart` — table-driven tests: too short, too long, invalid chars, profanity, trims whitespace, valid cases.
- Create `test/services/thank_you_letter_service_test.dart` — using `SharedPreferences.setMockInitialValues({})`: first call returns a template containing the name; calling 25 times returns 25 distinct templates; the 26th call resets and can repeat.
- Create `test/services/wall_of_fame_repository_test.dart` — `LocalWallOfFameRepository`: starts empty, `claim` appends and persists across a fresh instance, `nameExists` case-insensitive match.
- Create `test/widgets/landing_screen_test.dart` — pumps `LandingScreen` with mocked SharedPreferences, asserts exact title text "Please, give me 1 euro" and CTA "Send 1 euro" render.

**Verification:** `flutter test` — all green.

---

## Task 13: Build verification

**Commands:**
```bash
flutter analyze          # 0 errors
flutter test              # all pass
flutter build apk --debug # produces build/app/outputs/flutter-apk/app-debug.apk
```
Report the APK path back to the user for sideloading onto their phone.

---

## Execution note

Tasks executed directly in this session (no subagent dispatch) since this is one continuous implementation pass by the same agent that wrote the plan — batch execution, checkpointing after each task with `flutter analyze` on the touched files.
