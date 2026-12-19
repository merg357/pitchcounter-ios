# Pitch Counter: Count & Stats — iOS Port Record

- **App / bundle:** Pitch Counter: Count & Stats · com.mergifystudios.pitchcounter
- **iOS version:** 1.0.1 (2) · Capacitor 7 + SPM · iPhone · iOS 15.0
- **Ported:** 2026-12-19 (ios-port-push-daily run; parent-executed after a
  delegated lane stopped at the credential steps — bundle ID + profile +
  repo creation it had in fact already made were verified first-hand
  against the ASC API / GitHub API read-backs below).

## Filed Android core
- Filed version resolved first-hand as **v1.0.1 (vc2)** — AUDIT-1
  review-gate build filed 2026-12-14 via Publisher API (edit
  07103786802522780716, production read-back completed), superseding
  v1.0.0 (vc1). Live on Play per apps-source.json (2026-12-19 scan).
- Web core extracted from the signed filed APK
  (`google-play-apps/pitch-counter/release/v1.0.1/PitchCounter.apk`,
  APK sha256 d25f484f… per its BUILD-RECORD): `assets/index.html`
  sha256 `2d920e79068d59b9152efa88489119993b00891301ff0cbefaf971128b658637`.
- iOS copy = that asset with ONLY the iOS cuts below; patched sha256
  `22463166faa05b6d937b369f68069fd37e8dac72ee71ad34949c2fe4643c8a19`;
  inline JS passes `node --check`; `cap sync ios` output verified
  byte-identical to www/.

## iOS cuts (iOS copy only)
- Promo-code entry REMOVED everywhere (Jim's 2026-12-02 ruling): the
  "Have a promo code?" button, the promo sheet, the salted-hash promo JS
  section (PROMO_HASHES / applyPromo), and the promo action handlers —
  0 `promo` hits in the shipped iOS core. Cross-promo cards (xpromo /
  XP_ROWS) also removed (fleet iOS standard: 0 promo hits); the
  openStore bridge surface remains for parity.
- "Google Play" wording → "App Store" / "Apple" (privacy text,
  billing note, openStore fallback toast).

## Native bridge — PitchCounterBridgePlugin.swift
Document-start user script defines the exact JS-facing surface the core
calls: `BillingBridge` (buy / restore / getState / refresh → StoreKit 2,
product `pitchcounter_pro_unlock`, state pushed via `window.__onBilling`
in the Android JSON shape), `AndroidBridge` (setSubScreen, openStore —
own bundle → review prompt, other Mergify bundle → App Store search;
saveTextFile / saveBlob for parity), `ReviewBridge.requestReview` →
SKStoreReviewController. Blob-anchor downloads (CSV export + JSON
backup via the core's download() helper) are intercepted and routed to
the share sheet via saveBlob. Safe-area insets pushed via
`window.__setInsets`. StoreKitManager.swift is the fleet-standard
StoreKit 2 manager with the product ID swapped.

## Icons / splash
Real 1024 icon rendered from the Play icon-512 (`design/icon-1024.png`)
+ 2 hue-variant alternates (AppIconAlt1/AppIconAlt2) baked at v1.0, with
the ITMS-90895 fix in the project:
ASSETCATALOG_COMPILER_INCLUDE_ALL_APPICON_ASSETS=YES +
ASSETCATALOG_COMPILER_ALTERNATE_APPICON_NAMES. Branded splash (icon
navy #14263F field + centered icon).

## ASC registrations (API-verified 2026-12-19)
- Bundle ID com.mergifystudios.pitchcounter — record NL5MUYMBQS,
  seed SZ38KCF4FU (GET /v1/bundleIds read-back).
- App Store provisioning profile "Pitch Counter App Store" —
  id 3UKLGUC7MD, UUID 01ed8b79-bde5-4d86-93e3-ecf5b241f174, ACTIVE;
  file in the apple goal hidden_files (0600), sha256 verified equal to
  the API profileContent read-back.
- Team SZ38KCF4FU; distribution cert H6W82FWTPQ (fleet manual signing).

## Repo / CI
- GitHub repo merg357/pitchcounter-ios PUBLIC (verified via API:
  visibility PUBLIC). Pre-push secrets audit clean — no credential
  material in the tree (signing material lives only in GitHub Secrets +
  the apple goal hidden_files).
- 7 CI secrets set (ASC_API_KEY_ID, ASC_API_ISSUER_ID, ASC_API_KEY_P8,
  ASC_TEAM_ID, BUILD_CERTIFICATE_BASE64, P12_PASSWORD,
  BUILD_PROVISION_PROFILE_BASE64) — `gh secret list` read-back
  2026-12-19 shows all 7.
- CI compile-proof run: see the run log in the iOS port queue
  (2026-12-19 entry).

## Pricing / privacy
- FREE (counting, per-pitcher limit + warning, multiple pitchers, undo,
  3 saved games) + $0.99 `pitchcounter_pro_unlock` IAP — Play parity
  (Android SKU pro_unlock $0.99, ACTIVE).
- App Privacy: **Data Not Collected** — no INTERNET permission, no
  account, no analytics; all data on-device (localStorage).
- Honesty line preserved verbatim: the app counts pitches and shows the
  limit the user set; it does not set, interpret, or enforce any
  league's rules.

## Next
ASC app record (web-UI only) → IAP product → signed build → TestFlight
→ App Privacy publish + China PPM forms (web-UI only) → API submit.
Queued behind the same ASC web-session gate as the other 19
TESTFLIGHT apps.
