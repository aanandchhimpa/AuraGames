# 08: Services plan (Play Games, ads, consent, billing, release)

Version 2.1, for **Flutter**. Date: 2026-12-27. For the engineers. This is a plan, not legal advice.

**Changes in version 2.1:** the save is a folder with several files, with the sizes of 03, section 9 (2.3). `audioplayers` is in the package list and the smoke test (6.1, 1.2). No Flame in 1.0.

## 0. What changed from version 1

The owner changed the engine from Unity to **Flutter (Dart)** (`STUDIO_LOOP.md` section 2). Version 1.0 does not use Flame (03, section 3.1). The economy (`07_ECONOMY.md`) is now accepted, and its section 12.1 changes are applied here.

| Changed | Version 1 | Version 2 |
|---|---|---|
| Packages | Unity plugins | Flutter packages (section 6) |
| Cloud save | Unity plugin with manual conflicts | The Flutter plugin cannot merge conflicts. We add a small Kotlin bridge of our own (2.3) |
| Ad placements | A, B, C, D | The only list is `07_ECONOMY.md` section 5: A1, A2, A3, I1. Daily double, free points and backup hints are gone |
| Forced ad | After each case, 10 minutes apart | Story, cold, odd and house files only, 20 active minutes apart |
| Achievements | About 15 | About 30 (`02` section 11.7) |
| Save | 6 cases | About 930 items |
| Closed test ads | Test ids | Same, now with a build switch (6.3) |
| New | - | Dart service interfaces (1.3), tests without a phone (1.4), smoke test (1.2) |

**Carried over unchanged in substance:** audience 13+, offline first, sign-in behaviour, the "remove ads" product and price, UMP consent rules, age and content rating settings, test ids, `app-ads.txt`, privacy policy, data deletion, Play Games setup, testing rule, owner-only steps, most risks.

## How sure each fact is

| Mark | Meaning |
|---|---|
| **[V]** | I read the page or the file on 2026-12-26. Web pages were read through a summarising tool. Read them again before release. |
| **[S]** | Seen only in a search result. |
| **[NV]** | Not verified. Nobody has checked it. |
| **[R2 §n]** | Carried from `research/R2_policies.md`, section n. Read by its author, not again by me. |
| **[OC]** | Our choice. A design decision, not a rule. |

**Assumed:** audience 13+ (fixed decision). The game works fully offline and without sign-in. The local save comes first.

---

## 1. Summary and build order

| Service | Used for | Package |
|---|---|---|
| Local save | All progress | our code + `path_provider` |
| Play Games Services v2 | Sign-in, achievements | `games_services` |
| Play Games Saved Games | Cloud backup | our own Kotlin bridge |
| AdMob + UMP | Rewarded ads, one forced ad, consent | `google_mobile_ads` |
| Play Billing | One product: remove ads | `in_app_purchase` |

No Firebase, no server, no accounts of our own, no leaderboards. [OC]

### 1.1 Build order

| Step | Work | Done when |
|---|---|---|
| 0 | **Smoke test** (1.2) | All checks in 1.2 pass |
| 1 | Service interfaces and fakes (1.3). Local save and merge code (2.3) | Tutorial runs with fakes. Merge tests pass |
| 2 | Consent and ads with test ids | Every case in section 3 tested, also in airplane mode |
| 3 | Billing: remove ads | Buy, cancel, pending, refund, restore tested with license testers |
| 4 | Sign-in and achievements | Tested with a tester account |
| 5 | Cloud save bridge | Two-phone conflict test passes |
| 6 | Release checks and closed test | Section 7 is all ticked |

### 1.2 Smoke test (do it early, not at the end)

Make an empty Flutter app with `games_services`, `google_mobile_ads`, `in_app_purchase`, `path_provider`, `audioplayers` and an empty Kotlin channel. Run **one Gradle build at a time** (PC limit).

- [ ] `flutter build appbundle --release` succeeds.
- [ ] `flutter build apk --release --split-per-abi` succeeds, and the app starts on a real phone.
- [ ] A test rewarded ad, a test interstitial and the debug EEA consent form show.
- [ ] A short sound plays on the phone with `audioplayers`, also after a test ad was closed.
- [ ] 16 KB check passes for every native library (section 7).
- [ ] `pubspec.lock` has `in_app_purchase_android` 0.5.5 or newer.
- [ ] Write down the APK and AAB sizes. This is our size baseline.

Start from AuraLink's Android setup [V: `D:\games\games\auralink\app\android`; its `build` folder holds release builds]:

| Item | Value |
|---|---|
| Flutter / Dart on this PC | 3.47.2 / 3.13.2 [V] |
| Android Gradle Plugin / Gradle / Kotlin | 9.1.0 / 9.3.1 / 2.4.0 [V] |
| Java target | 17 [V] |
| min / target / compile SDK | Flutter defaults: 24 / 36 / 36 [V: Flutter SDK `FlutterExtension.kt`] |
| NDK | 28.2.13676358 (Flutter default) [V] |
| `gradle.properties` | `android.builtInKotlin=false`, `android.newDsl=false` [V] |

- Keep `builtInKotlin=false` until every plugin supports built-in Kotlin [V: [Flutter guide](https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin)].
- AuraLink allows Gradle 8 GB of memory (`gradle.properties`). Try a lower value on this PC. [OC]

### 1.3 Service interfaces in Dart

Game code uses only these. It never imports a plugin. Every call has a timeout and returns a result. It never throws and never blocks play.

```dart
abstract interface class GameServices {          // Play Games
  Stream<String?> get playerId;                  // null = not signed in
  Future<bool> signIn();
  Future<bool> unlock(String key);
  Future<bool> setSteps(String key, int steps);  // incremental
  Future<bool> showAchievements();
}

abstract interface class CloudStore {            // raw bytes, no merging
  Future<CloudOpen> open();                      // Data | Empty | Conflict | Failed
  Future<bool> write(Uint8List data, SaveMeta meta);
  Future<CloudOpen> resolve(String conflictId, Uint8List data, SaveMeta meta);
}

abstract interface class Consent {
  Future<void> update();                         // every start
  Future<bool> canRequestAds();
  Future<bool> privacyOptionsRequired();
  Future<void> showPrivacyOptions();
}

enum RewardResult { earned, closedEarly, brokeAfterStart, notAvailable }

abstract interface class Ads {
  bool get rewardedReady;
  bool get interstitialReady;
  Future<RewardResult> showRewarded();
  Future<bool> showInterstitial();
  void preload();
}

enum OwnState { owned, notOwned, pending, unknown }

abstract interface class Store {
  Stream<OwnState> get removeAds;
  Future<String?> priceText();
  Future<void> buyRemoveAds();
  Future<void> restore();
}
```

- Real versions: `lib/services/plugin/`. Fakes: `lib/services/fake/`. [OC]
- `--dart-define=SERVICES=fake` runs the whole game with no network and no Google services. [OC]
- Fakes can be told to fail, time out, refuse, return "pending" or return a conflict.
- **Rules live in plain Dart, not in the wrappers:** the forced ad rule, reward limits, save merge, the achievement queue. They take a fake clock.

### 1.4 How each service is tested

| Service | Without a phone (`flutter test`) | Needs a real phone |
|---|---|---|
| Local save | Atomic write, broken file, newer format, worst-case size | Kill the app during play |
| Cloud save | Merge tests with two saves, in both orders, merged twice. Fake conflicts, 10-try limit | Two phones, both offline, then online |
| Play Games | Queue: earned offline or before sign-in is sent later. Fake refusal | Sign-in, achievements, store-signed build |
| Ads | The checks in `07` section 11.1 (T7, T10, T11, T13, T14). Each reward result | Test ads load and show |
| Consent | Flow with fake yes, no, error, offline | EEA debug form, privacy options |
| Billing | Fake owned, pending, cancel, refund, offline | License tester purchases from the internal track |
| Screens | Golden screenshot tests of shop, settings, hint and results buttons | Look at the real screen |

Android integration tests need a phone or emulator [V: [Flutter docs](https://docs.flutter.dev/testing/integration-tests)]. We plan on a phone, because this PC is short of memory. [OC]

---

## 2. Google Play Games Services v2

Use v2 only [R2 §4].

### 2.0 What AuraLink already does

All [V], from `D:\games\games\auralink\app`:

| Topic | How |
|---|---|
| Package | `games_services` 5.3.0 (`pubspec.yaml`, `pubspec.lock`) |
| Native SDK | `play-services-games-v2` 21.0.0, also added in `android/app/build.gradle.kts` |
| Start | `PlayGamesSdk.initialize` in `MainActivity.kt`. The plugin does not do it |
| App id | From `android/play_games.properties`; without it Play Games stays off |
| Sign-in | `lib/services/play_games_service.dart`: silent, `isSignedIn` with an 8 s timeout, `signIn()` on a tap |
| Achievements | Same file: `unlock`, and everything earned is sent again after sign-in |
| Cloud save | `lib/services/cloud_save_service.dart`: `SaveGame.saveGame` / `loadGame`, one snapshot. It lists saves first, to tell "no backup" from "read failed". It never uploads before reading |
| Firebase | Core, Analytics, Crashlytics, Remote Config. **No Firebase sign-in or database: its cloud save is Play Games, not Firebase** |
| Ads, purchases | No package found. AdMob and billing are new for this studio |

We reuse this pattern. We change only the conflict handling.

### 2.1 Sign-in

1. The game loads the **local** save and shows the title screen. It does not wait for Google.
2. Play Games signs in silently in the background [V: [authentication](https://developer.android.com/games/pgs/platform-authentication)].
3. **Success:** Google's welcome banner. The game gets the player id (`GameAuth.player` stream). Then cloud merge (2.3), then send earned achievements.
4. **No Play Games profile:** we add the manifest meta-data `com.google.android.gms.games.SUPPRESS_GAME_PROFILE_CREATION` = `true`, so there is no prompt at start. It needs SDK 21.0.0 or newer [V: [sign-in guide](https://developer.android.com/games/pgs/android/android-signin)]. After the tutorial we ask once: "Back up your progress with Google Play Games?" **Connect** / **Not now**. Connect calls `GameAuth.signIn()`.
5. **Failure or no internet:** no popup. The game goes on.
6. **Button:** Settings → "Google Play Games", and on our Achievements screen. After success it shows "Connected".

Notes:
- Google warns that suppressing the prompt means fewer signed-in players (same page). [OC] a calm first start is worth it.
- Initialise the SDK in an `Application` class, as Google's guide says [V]. AuraLink's `MainActivity` way is the fallback.
- Apply cloud data only on the title screen or between files, never during a puzzle.

### 2.2 Achievements

The list and names are in `02_GAME_DESIGN.md` section 11.7 (30 titles). They pay no game points (`07`).

| Point | Plan |
|---|---|
| Rules | At least 10; unique name, clear description, unique icon; all possible to earn [V: [achievements](https://developer.android.com/games/pgs/achievements); R2 §4] |
| First hour | At least 4 that everyone gets (Google now ties this to Quests [V]). `02` numbers 1–5 |
| Play Games points | Max 2,000 total, max 200 each, multiples of 5 [V]. [OC] proposal: 1–5: 10 each; 6–14: 20; 15–24: 35; 25–30: 50. Total 880. The rest is for later |
| Incremental | Counting goals: 13, 17, 23, 24. Use `setSteps` with the total, so sending twice is safe (added in `games_services` 5.3.0 [V: plugin changelog]) |
| Hidden | Story spoilers only. The designer marks them. **Still open:** `02` section 11.7 marks none yet |
| Icons | 512x512 PNG each, drawn by us [R2 §4] |
| Number 25 | Only if the owner says yes to the Memory glass (`02`) |

- Keep progress in the local save. After every sign-in, send all again.
- No achievement for ads, spending or daily streaks (`02`).

### 2.3 Cloud save

**The key finding.** `games_services` can save, load, list and delete saved games, with cover picture, description and play time. It **cannot merge a conflict**. Its Android code always opens with `RESOLUTION_POLICY_MOST_RECENTLY_MODIFIED` and has no conflict call [V: `SaveGame.kt` in 5.3.0 on this PC and on [GitHub master](https://github.com/Abedalkareem/games_services/blob/master/games_services/android/src/main/kotlin/com/abedalkareem/games_services/SaveGame.kt)]. So Google silently keeps the newer copy. A phone with less progress can replace a better one.

Google's native API does support manual merging [V: [saved games guide](https://developer.android.com/games/pgs/android/saved-games)]. The other Flutter packages, `play_games_services` (last release 2021) and `play_games` (2020), are discontinued [V: pub.dev API]. I found no maintained one with manual conflicts [S].

**Options compared**

| Option | Cost | Good | Bad |
|---|---|---|---|
| **A. Own Kotlin bridge to Saved Games** (recommended) | Free | Real merge; no new data collector; meets Google's cloud save rule | Native code we must test. About 150–250 lines, an estimate [NV] |
| **B. `games_services` save/load** (fallback) | Free | Already works in AuraLink | Newest copy wins on a conflict |
| C. Android Auto Backup (extra safety net) | Free, 25 MB per app [V: [Auto Backup](https://developer.android.com/identity/data/autobackup)] | No code, no sign-in | About daily, restores at install, can be off, no sync between two phones [V] |
| D. Firebase Auth (Play Games provider) + Firestore | Free up to 1 GiB stored, 50k reads and 20k writes per day [V: [pricing](https://firebase.google.com/pricing)] | Real sync with transactions; Flutter supports the provider [V: [FlutterFire](https://firebase.google.com/docs/auth/flutter/federated-auth)] | We then hold player data: security rules, deletion requests, more Data safety entries, maybe the account deletion rule [NV]. A web client secret in the console [V: [setup](https://firebase.google.com/docs/auth/android/play-games)] |
| E. Firebase Cloud Storage | Needs the paid Blaze plan [V: pricing] | - | Breaks the zero budget rule |

**Recommendation: A, with C switched on as well. Fallback: B.** Do not use D.

**Bridge (option A)**
- One `MethodChannel` in our Android code, behind `CloudStore`.
- `open`: `SnapshotsClient.open("progress", true, RESOLUTION_POLICY_MANUAL)`. Empty data = no backup yet. An error = "failed", and then we upload nothing.
- Conflict: return both versions and the conflict id to Dart. Dart merges. `resolveConflict` writes the result. It may conflict again: stop after 10 tries (guide) and try at the next start.
- Write: `writeBytes`, then `commitAndClose` with cover picture, description and play time.
- Limits: 3 MB data, 800 KB picture [R2 §4]. "Saved Games" must be on in Play Console.
- `games_services` stays for sign-in and achievements. That both work side by side is [NV]; the step 5 test settles it.

**Fallback (option B):** always load, merge with the local save, then upload. Each phone keeps its own full save, so lost cloud data returns when that phone syncs again. It is lost only if that phone is gone first.

**Auto Backup (C):** on by default [V]. Add backup rules so that **the whole save folder `saves/`** is backed up, with all its files, and nothing else. `store.json` (the purchase cache) and `settings.json` stay out. Test one restore.

**The save is a folder with several files** (03, section 9.1): `core.json`, `done_01.json` to `done_12.json`, and one `open/<id>.json` for each open case. Cloud save and Auto Backup both cover the whole folder of the player.

**How the files travel to Saved Games** (03, sections 9.2 and 9.4): all files are joined into one JSON file and compressed. This goes into **one slot**, `progress`. After a merge, the result is split into the files again.

**What is in the save** (all files together; the form of `07` section 10)

Everything has its own fixed id, so two copies join without paying twice.

| Data | Stored as | Merge rule |
|---|---|---|
| Format version, `resetCount` | numbers | Higher `resetCount` wins completely. Never overwrite a newer format |
| Finished files and small items (900+) | short form: id, paid parts, seals and puzzles, A2 mark | Keep all ids and all paid marks |
| Open files (several) | full state: room, cards, items, puzzle states, paid parts, progress number | Finished beats open. Else higher progress number. Never mix one file's state from two phones. Paid marks and opened hints are kept from both |
| Spent | ids with the price paid: hints, skips, goods, colour sets | Keep all. Charged once |
| Forgiven debt | number | Higher value, then raise it if the balance would be below 0 |
| Patience clocks | per open goal: active seconds, different tries | Higher seconds. All tries |
| Forced ad | active seconds since the last full-screen ad | Smaller value (fewer ads) [OC] |
| Ad rewards | A3 date, today's counters | Later date and higher count. Then the clock-back rule below |
| Letters | last date, waiting letters, next letter number | Later date; waiting letters from the newer copy; higher next number |
| Office layout, read marks | | Newer copy |
| Achievement progress | | Highest |
| Play time | | Larger |

- **The balance is calculated:** earned − spent + forgiven debt. It is not stored as one number. All amounts are in `07`.
- **Clock moved back** (`07` section 9): if the phone's date is earlier than the saved date, the saved date becomes today. No letter now; the next comes tomorrow. A2 and A3 counts are not reset. No message.
- Settings stay on the phone. "Remove ads" comes from Google Play only.
- **Size** (03, section 9.2; calculated, not measured): normally about **91 KB**, at worst about **370 KB**, before compression. A test fails above 500 KB. The Saved Games limit is 3 MB, so the worst case **fits**: it is about 12% of the limit. It is also far below the 25 MB of Auto Backup.
- **Another Google account** on the same phone: one local save folder per player id. Guest progress goes to the first account only.
- Broken cloud data: ignore it, keep local, do not upload over it until it is understood.

**When to save and upload** [OC]
- Phone: after every action (`02`), and when the app goes to the background. Write a temp file, then rename.
- Cloud: after a finished file, when going to the background with changes, after spending points (at most once a minute), and after sign-in.
- Offline writes sync later [V: guide].

**What the player sees**
- Settings: "Cloud backup: on, last saved 5 min ago" or "Cloud backup: off. Your progress is saved only on this phone."
- When cloud data adds progress: "Your progress was restored." **No conflict question.**
- Cover text: "Chapter 3 · 212 files · 41 h". Picture: our own drawing.
- "Erase progress" asks twice, raises `resetCount` and says the cloud backup is reset too.

**`02` screen 29 ("Save conflict", player chooses)** is not needed with this merge. **Done:** `02` version 2.2 removed it (`02` section 13.1).

### 2.4 Fully offline

The whole game plays: points, hints, patience, buying with points. No popups. Achievements wait. Cloud upload waits. No ads appear and their buttons are hidden. Buying "remove ads" is not possible; a bought one keeps working from the phone's cache.

---

## 3. Ads

### 3.1 Placements

**The only list is in `07_ECONOMY.md` section 5: A1, A2, A3, I1.** It holds the places, rewards, limits, hide rules and what a buyer gets. It is not repeated here. A new placement needs a change there first.

What the engineer builds:
- **Ad units:** one rewarded unit (A1, A2, A3) and one interstitial unit (I1).
- **Numbers** (rewards, limits, 20-minute gap) come from the economy JSON, not from Dart code (`07` section 10).
- **I1 order:** results screen → player taps **"Back to the office"** → ad → office.
- **I1 gap:** **20 active minutes** since any full-screen ad, also a rewarded one. "Active" means the game is in front and was touched in the last 60 seconds. Ads and the pause menu do not count. The first count starts at the end of the tutorial.
- About **1.6 forced ads a day** for a player with 1 hour a day (`07` section 6.1). An estimate.

### 3.2 "Remove ads"

No forced ad, ever, and no ad is loaded. A1, A2 and A3 give the reward at once, with the same limits. So hint levels 2 and 3 are free for buyers. Skips still cost points or patience. A buyer's button does not say "Watch 1 ad".

Policy rules [R2 §3]: rewarded ads need a tap; "no" is one tap and never blocks play; show the reward first and always give it. Forced ads never at launch or exit, never during play, never on the way into a file, never two in a row.

### 3.3 Loading and failure

Guides: [quick start](https://developers.google.com/admob/flutter/quick-start), [rewarded](https://developers.google.com/admob/flutter/rewarded) [V].

- Order: consent, then `RequestConfiguration`, then `MobileAds.instance.initialize()`, then preload. Once per start.
- Keep one rewarded and one interstitial ready. An ad shows once [V]; dispose it and load the next.
- Reload an ad older than one hour (carried from version 1; [NV] for Flutter).
- After a failed load wait 30 s, 2 min, 10 min; try again when the game returns to the front. No fast loops. [OC]
- Pause sound and the active-time counter during an ad.
- Save the reward at once in `onUserEarnedReward` [V].

| Situation | What happens |
|---|---|
| Ad ready | The button shows the exact reward first |
| No ad (offline, no fill) | **The button is hidden.** The reward does not become free and the limit is not used. **There is no backup hint.** Patience still works |
| Ad breaks after the tap | The reward is given |
| Player closes early | No reward and no message. They can try again |
| App is killed during the ad | No reward unless it was already earned |
| I1 not loaded or fails | Nothing. The office opens. No waiting |

### 3.4 Age and content settings (13+)

- Play Console: tick 13-15, 16-17, 18+. Nothing under 13 [R2 §2].
- `maxAdContentRating: MaxAdContentRating.pg`, and the same limit in the AdMob console [V: [targeting](https://developers.google.com/admob/flutter/targeting); R2 §3].
- `ageRestrictedTreatment: AgeRestrictedTreatment.unspecified` [V: same page]. Set both **before** initialise. One config value. **The owner should confirm** (India risk, section 9).
- Do not use the old child-directed and under-age-of-consent tags; they are deprecated [V].
- No mediation in 1.0. [OC]

### 3.5 Test ids

[V: [Android test ads](https://developers.google.com/admob/android/test-ads)] (the Flutter test page lists only a banner id [V]).

| Item | Test id (Android) |
|---|---|
| Rewarded | `ca-app-pub-3940256099942544/5224354917` |
| Interstitial | `ca-app-pub-3940256099942544/1033173712` |
| App id | `ca-app-pub-3940256099942544~3347511713` (carried from version 1) |

The closed test uses test ids. Add the owner's phones as AdMob test devices before release. Never tap your own live ads.

### 3.6 app-ads.txt

- New AdMob apps do not serve fully until it is verified [R2 §3].
- It must be at the root of the developer website in the store listing: `https://site/app-ads.txt` ([AdMob help](https://support.google.com/admob/answer/9363762), carried).
- Free way: a GitHub Pages **user site** (`<username>.github.io`). A project site will not work. That AdMob accepts a `github.io` host is [NV]. Backup: Firebase Hosting.
- If the owner already has a developer website for AuraLink, use it.

---

## 4. Consent and privacy

### 4.1 UMP flow

UMP comes with `google_mobile_ads` [V: its `build.gradle`, UMP 4.0.0]. Calls [V: [privacy guide](https://developers.google.com/admob/flutter/privacy)].

At **every** start:
1. `ConsentInformation.instance.requestConsentInfoUpdate(...)`.
2. `ConsentForm.loadAndShowConsentFormIfRequired(...)`, on the title screen.
3. If `canRequestAds()` is true: set age and rating, initialise ads, preload.
4. On failure (offline): still ask `canRequestAds()`. It may be true from last time. Never block play.

- **Privacy options:** Settings button when `getPrivacyOptionsRequirementStatus()` is `required`; it calls `showPrivacyOptionsForm`.
- "No" to consent must not limit the game.
- Test with `ConsentDebugSettings` (EEA) on a test device. Remove it before release. `reset()` is for testing only.
- Buyers: no ads load, so we skip the form. The Privacy options button stays. [OC, check before release]

### 4.2 Privacy policy

Required in Play Console and in the game [R2 §6]. In plain words: who we are and a contact email; what AdMob, Play Games, Google Play billing and our game handle, with links; progress stays on the phone, in the player's Google Play Games account and in Android backup; we run no server and no accounts; ages 13+; how to delete data and change consent.

### 4.3 Data safety form (expected answers)

SDK data counts as our data [R2 §6]. Check again with the final versions.

| Data type | From | Collected | Shared | Purpose |
|---|---|---|---|---|
| Approximate location (from IP) | AdMob | Yes | Yes | Ads, analytics, fraud prevention |
| App interactions | AdMob, Play Games | Yes | Yes (AdMob) | Ads, analytics, app function |
| Crash logs, diagnostics | AdMob, Play Games | Yes | Yes (AdMob) | Analytics, app function, fraud prevention |
| Device or other ids | AdMob | Yes | Yes | Ads, analytics, fraud prevention |
| User id (player id) | Play Games | Yes | No | App function, analytics |
| Game progress, achievements, save picture | Play Games | Yes | No | App function |

- AdMob rows: [V: [data disclosure](https://developers.google.com/admob/android/privacy/play-data-disclosure), legacy SDK 25.6.0; we ship 25.5.0]. Play Games rows: [R2 §6]. The form categories are our reading [NV].
- **Purchase history:** Google says payment data handled only by Play billing generally need not be declared [V: [Data safety help](https://support.google.com/googleplay/android-developer/answer/10787469)]. We only read "owned or not" on the phone and send it nowhere, so we plan not to declare it [NV].
- Android Auto Backup: we never see that data; probably no entry [NV].
- Encrypted in transit: yes. Deletion on request: yes (4.4). Account creation in the app: no.
- The ads SDK adds the advertising id permission; expect an **advertising ID declaration** [NV].
- We add no analytics or crash package. If one is added later, update this table.

### 4.4 Data deletion

The policy and Settings → "Your data" explain:
1. Phone: Settings → Erase progress, or uninstall.
2. Cloud save and achievements: delete this game's data in the Google Play Games app or Google account. Exact menu path [NV]; test it and write the real steps.
3. Android backup: the phone's backup settings [NV path].
4. Ad data: reset or delete the advertising id in Android settings; change consent.
5. Other questions: email us; answer within 30 days. [OC]

---

## 5. Billing: "Remove ads"

### 5.1 Product

| Point | Plan |
|---|---|
| Product id | `remove_ads`. It can never be changed or reused [S] |
| Type | One-time, non-consumable |
| Price | **USD 2.99**, **INR 149** [OC] |

Why: a close rival sells ad removal with a bonus scene at $2.99 (`research/R3_game_teardowns.md`). No rival rupee price was verified. Our share is about 85% before tax in the 15% tier [R2 §5]. Show only the price text from the store.

### 5.2 Purchase flow

Package: `in_app_purchase` [V: [README](https://github.com/flutter/packages/blob/main/packages/in_app_purchase/in_app_purchase/README.md)].

1. At start: listen to `purchaseStream` first, then query the product and past purchases.
2. Buy with `buyNonConsumable`. Never consume.
3. **Purchased or restored:** switch ads off, save that, then call `completePurchase` if `pendingCompletePurchase` is true. This acknowledges it. Without it within **3 days** Google refunds [V].
4. **Pending** (`PurchaseStatus.pending`): give nothing yet. "Payment pending. Ads will stop when the payment is complete."
5. Cancel or error: back to the shop. No scary message.
6. New phone: the start query gives it back. Also a "Restore purchase" button (`restorePurchases`).
7. Offline: use the state saved on the phone.
8. **Refund:** use `InAppPurchaseAndroidPlatformAddition.queryPastPurchases()` [V: package source]. Turn ads on again only if `error` is null and the product is not there. Rewards already given stay (`07`).
9. No server check in 1.0. [OC] Some cheating is possible.

It is tied to the Google account that bought it, not to Play Games sign-in.

### 5.3 What the shop says

> **Remove ads — {price}**
> One payment. No subscription. You never see an ad again.
> • No ads between files.
> • Reward buttons give your reward at once. Daily limits stay.
> • Puzzle skips still cost points, or are free after some tries.
> • Stays yours on a new phone with the same Google account.
> [Buy] [Restore purchase]

After buying: "Ads removed. Thank you!" No countdown, no pressure.

---

## 6. Packages, versions, ids

### 6.1 Packages (pin exact versions)

| Package | Use | Version and date | Android | Known problems |
|---|---|---|---|---|
| [`google_mobile_ads`](https://pub.dev/packages/google_mobile_ads/changelog) | Ads, UMP | 9.3.0, 2026-12-09 [V] | minSdk 24; `play-services-ads` 25.5.0, UMP 4.0.0 [V: [build.gradle](https://github.com/googleads/googleads-mobile-flutter/blob/main/packages/google_mobile_ads/android/build.gradle), main branch] | Has an optional "next-gen" SDK, off by default [V]. Leave it off. Build with our other plugins [NV] |
| [`in_app_purchase`](https://pub.dev/packages/in_app_purchase) | Billing | 3.3.2, 2026-12-10 [V] | SDK 24+ [V] | Refund check needs the Android addition (5.2) |
| [`in_app_purchase_android`](https://pub.dev/packages/in_app_purchase_android/changelog) | comes with it | 0.5.5, 2026-10-19 [V] | **Play Billing 9.1.0** [V] | 0.5.0 used Billing 8.0.0. Check the lock file |
| [`games_services`](https://pub.dev/packages/games_services) | Sign-in, achievements | **5.3.0** (the version in AuraLink [V]). Latest 5.4.2, 2026-12-06 [V] | Play Games SDK 21.0.0 [V]; Google's newest is 22.1.0 [V: Google Maven] | No conflict merge (2.3). Does not initialise the SDK. Needs Flutter 3.44+ [V] |
| [`path_provider`](https://pub.dev/packages/path_provider) | Save folder | 2.1.7, 2026-12-17 [V] | - | Needs Flutter 3.47+ [V] |
| [`audioplayers`](https://pub.dev/packages/audioplayers) | Sound (03, section 10.5) | 6.8.1 is on this PC. **Version and licence: to verify** in the smoke test | To verify | AuraLink ships with it (03, section 10.5). Build with our other plugins [NV] |

- Why 5.3.0: it works on this account today. 5.4.x mainly adds friends features [V: changelog], which we do not use.
- **Billing minimum:** Billing 7 ended on 2026-08-31 (extension to 2026-11-01). Version 8 is accepted until 2027-08-31, version 9 until 2028-08-31 [V: [deprecation FAQ](https://developer.android.com/google/play/billing/deprecation-faq)]. We meet it.
- Flame is not used in 1.0 (03, section 3.1).
- Firebase is not used. If ever needed: `firebase_auth` 7.2.0 and `cloud_firestore` 7.3.0, both 2026-12-14 [V].

### 6.2 Android facts for release

| Fact | State |
|---|---|
| Target API | **36 or higher** for new apps since 2026-08-31 [V: [Play help](https://support.google.com/googleplay/android-developer/answer/11926878)] |
| Minimum SDK | **24**. Flutter supports API 24 and up [V: [platforms](https://docs.flutter.dev/reference/supported-platforms)] |
| 16 KB pages | Required; from 2027-02-01 updates without it cannot be released. NDK r28+ aligns by default; prebuilt SDK libraries must be checked [V: [page sizes](https://developer.android.com/guide/practices/page-sizes)] |
| Format | Android App Bundle |
| Size, empty Flutter app | **Not found** for current Android. Flutter's page gives only an old iOS figure, 5.4 MB [V: [app size](https://docs.flutter.dev/perf/app-size)] |
| Size added by these packages | **Not found.** The smoke test measures it |
| Size seen on this PC | AuraLink (full game with Firebase and Play Games, no ads or billing): arm64 APK 23 MB, AAB 58 MB [V: files in its `build` folder]. The AAB is not the download size |

### 6.3 Ids and keys

- **Real ids, keys, passwords and the keystore never go into git** (`STUDIO_LOOP.md`).
- In git: `service_ids.example.json`, with test ids and fake values:

```json
{
  "ADS_MODE": "test",
  "ADMOB_APP_ID": "ca-app-pub-3940256099942544~3347511713",
  "ADMOB_REWARDED_ID": "ca-app-pub-3940256099942544/5224354917",
  "ADMOB_INTERSTITIAL_ID": "ca-app-pub-3940256099942544/1033173712",
  "PLAY_GAMES_APP_ID": "",
  "ACH_MOVING_IN": ""
}
```

- Real values: `service_ids.local.json`, in `.gitignore`.
- **Dart:** `flutter build appbundle --release --dart-define-from-file=service_ids.local.json`, read with `String.fromEnvironment` [NV: flag not re-read today].
- **Android manifest:** `build.gradle.kts` reads the same file and sets the AdMob app id (`manifestPlaceholders`, meta-data `com.google.android.gms.ads.APPLICATION_ID` [V: quick start]) and the Play Games id (`resValue`, as AuraLink does). One source for both.
- Empty Play Games id: Play Games stays off and the build still works (AuraLink's way).
- **No flavors in 1.0.** [OC] One switch, `ADS_MODE`, is enough. Flavors can come later [V: [Flutter flavors](https://docs.flutter.dev/deployment/flavors)].
- **Build guard:** `ADS_MODE=test` fails if any ad id is not a test id. `ADS_MODE=live` fails if any is a test id or empty, or if consent debug is on. Debug builds only allow `test`.
- The product id is a normal constant: `remove_ads`.
- Signing: `android/key.properties`, outside git (AuraLink's way). Two backups of the upload key outside this PC.

---

## 7. Build and release checklist

**Build**
- [ ] Target API 36+, min 24, app bundle.
- [ ] 16 KB: every `.so` shows `align 2**14` or more (`llvm-objdump -p`), and `zipalign -c -P 16 -v 4` passes on an APK [V: page sizes].
- [ ] Play Billing 8+ (we ship 9.1.0).
- [ ] Memory tested on a cheap phone; DEX under 50 MB or shrunk [R2 §6].
- [ ] `ADS_MODE=live` for production; no debug consent code; no real ids in git.
- [ ] Keep the debug symbol files of each release.

**Play Games**
- [ ] 10+ achievements, 4 in the first hour, icons [R2 §4].
- [ ] Cloud save with picture, description, play time and merge [R2 §4].
- [ ] Play Games settings published **before** the game [V: [setup](https://developer.android.com/games/pgs/console/setup)].
- [ ] SHA-1 of the **Play app signing** key added, or sign-in fails in store builds [V: same page].
- [ ] Cloud consent screen published [V: same page].

**Store and declarations**
- [ ] Audience 13+. Contains ads. In-app purchases [R2 §2, §6].
- [ ] Content rating form, answered truthfully [R2 §6].
- [ ] Data safety form and privacy policy link [R2 §6].
- [ ] AI-made store pictures declaration, if it applies [R2 §6].
- [ ] Trader status [R2 §6].
- [ ] Developer website and `app-ads.txt` [R2 §3].

**Testing before production** [R2 §6]
- [ ] Closed test: **12+ testers, 14 days in a row** (invite 15–20). This is for new personal accounts. The owner already ships AuraLink, so check what Play Console asks for this new app.
- [ ] Apply for production access. Review usually takes 7 days or less.

---

## 8. What only the owner can do

Never send passwords, keystore files or payment details in chat. Ids go into the local file (6.3).

| # | Step | When |
|---|---|---|
| 1 | Confirm the final name (`research/D2_names.md`) | Next gate |
| 2 | Choose the **package name**. It can never change. Use a code word, not the title | Before the first upload |
| 3 | Play Console: check payments profile (needed to sell), tax, trader status, 15% fee tier | Now |
| 4 | Collect 15–20 testers. Keep the list out of git | Start now |
| 5 | Play Console: **Create app** (type: Game) | Early |
| 6 | Create the upload key with the engineer's steps, back it up, upload to **Internal testing**, accept Play App Signing | With the smoke test if possible |
| 7 | Play Games Services: create the project, OAuth consent screen, Android credentials for **both** SHA-1 keys, switch on Saved Games, add testers | Before sign-in tests |
| 8 | Add the achievements and icons (we give a table and files) | With step 4 of the build order |
| 9 | Free website with privacy policy and a studio contact email | Before the closed test |
| 10 | AdMob: account, app, 1 rewarded and 1 interstitial unit, max rating PG, consent message (EEA/UK/CH), payment details | Before release |
| 11 | Play Console: product `remove_ads`, USD 2.99 / INR 149, activate; add license testers. Needs a build with billing uploaded | With step 3 of the build order |
| 12 | `app-ads.txt` on the site; website in the store contact details; link the app in AdMob | Before and after listing |
| 13 | Data safety, content rating, audience, ads and other declarations; store listing (we write drafts) | Before the closed test |
| 14 | Closed test, then apply for production | Release phase |
| 15 | Publish Play Games settings, then the game | Release |

All accepting of terms is done by the owner.

---

## 9. Risks and open questions

**Risks** (most serious first)

1. **Cloud save.** The Flutter plugin cannot merge. Our bridge is new code, and a fault can lose a player's months of progress. Fix: merge tests, two-phone test, local save always kept.
2. **India's data law (DPDP).** As we understand it, it treats people **under 18** as children and limits tracking and targeted ads. Main duties start about May 2027 ([PIB note](https://static.pib.gov.in/WriteReadData/specificdocs/documents/2025/nov/doc20251117695301.pdf)) [S]. This may affect 13–17 players. Get advice before release. A careful option: non-personalised ads in India.
3. **Build clashes** between the plugins, or with the Android Gradle Plugin 9 Kotlin change. Fix: smoke test first.
4. **Release is slow** (testers, account checks, review).
5. **Sign-in works in testing but fails from the store** (wrong SHA-1).
6. **Google says the art appeals to children** [R2 §2]. Then change pictures or go mixed audience.
7. **Low income.** About 1.6 forced ads a day is only an estimate (`07`).
8. **Ads not serving** because `app-ads.txt` on a free host is not accepted.
9. **One maintainer** for `games_services`. Our own bridge already covers the hard part; sign-in and achievements could move into it too.

**Open questions**
- Owner: is a public contact email fine?
- Owner: is Android Auto Backup of the save folder fine (it goes to the player's own Google Drive)?
- Owner: the economy questions are in `07` section 12.3.
- Designer: remove `02` screen 29. **Done** (`02` version 2.2).
- Designer: mark the hidden achievements in `02` section 11.7. **Still open.**
- Later, not in 1.0: mediation, analytics, crash reporting, Level Up programme.
