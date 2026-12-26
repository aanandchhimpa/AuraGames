# 08: Services plan (Play Games, ads, consent, billing, release)

Date: 2026-12-26. For the engineers. This is a plan, not legal advice.

**How to read the sources**
- **[R2 §n]** = section n of `research/R2_policies.md`.
- A link = an official page read on 2026-12-26 through a summarising tool. Read it again before release.
- **[Our choice]** = a design decision by us, not a rule.
- **Not verified** = nobody has checked it yet.

**Assumed:** audience 13+ (owner must confirm). The game works fully offline and without sign-in. Local save comes first.

---

## 1. Summary

**What we add**

| Service | Used for |
|---|---|
| Local save (GameKit `save`) | All progress. The only save the game needs to run. |
| Google Play Games Services v2 | Sign-in, achievements, cloud backup. No leaderboards. |
| AdMob + UMP | Optional rewarded ads, one ad between cases, consent message. |
| Unity IAP | One product: remove ads. |

**Build order**

| Step | Work | Done when |
|---|---|---|
| 0 | **Plugin smoke test.** Empty project with the three plugins together. Do it early (Phase 2 or 3), not in Phase 5. | A release APK/AAB builds in batch mode, starts on a phone, and passes the 16 KB check (section 7). |
| 1 | Service interfaces in `com.gamekit.services` with fake versions. Local save with cloud-ready fields (section 2.3). | Tutorial runs with all fakes. Tests cover the save merge. |
| 2 | Consent (UMP) and ads with test ids. | Every row of section 3 tested, also in airplane mode. |
| 3 | Billing: remove ads. | Buy, cancel, pending, refund and restore tested with license testers. |
| 4 | Sign-in and achievements. | Tested with a tester account. |
| 5 | Cloud save. | Two-phone conflict test passes. |
| 6 | Release checks and closed test. | Section 7 is all ticked. |

GameKit `services` is an empty skeleton today. We must write it.

**Engineering rules** [Our choice]
- Game code talks only to our interfaces (`IAds`, `IStore`, `IGameServices`, `ICloudSave`). Never to a plugin directly.
- No service may block the game. Every call has a timeout and a failure path.
- One config value holds the age treatment and one switches sign-in on or off. A later audience change is then cheaper [R2 §2].

---

## 2. Google Play Games Services v2

Use v2 only. v1 cannot be used for a new game [R2 §4].

### 2.1 Sign-in

1. The game starts. It loads the **local** save and shows the title screen. It does not wait for Google.
2. In the background, Play Games signs in automatically and silently [R2 §4].
3. **Success:** the player sees Google's small welcome banner. Then the game loads the cloud save and merges it (2.3). Then it sends any achievements already earned.
4. **Player has no Play Games profile:** we switch off Google's automatic "create a profile" screen at start [R2 §4]. We ask once, after the tutorial: "Back up your progress with Google Play Games?" with **Connect** and **Not now**. Connect calls `ManuallyAuthenticate`.
5. **Sign-in fails or there is no internet:** no error popup. The game continues as normal. The "Sign in" button stays available.
6. **Where the button lives:** Settings → "Google Play Games". Also on our Achievements screen when not signed in. After success the row shows "Connected".

Notes:
- To switch off the profile screen, add the meta-data `com.google.android.gms.games.SUPPRESS_GAME_PROFILE_CREATION` to the Android manifest. It needs plugin 2.1.0 or newer. Google warns that fewer players will then be signed in ([Unity guide](https://developer.android.com/games/pgs/unity/unity-start)). [Our choice] is a calm first start. We can remove the line later.
- Google recommends waiting on a standby screen for the sign-in result (same page). We do not wait, because the game must work without sign-in [R2 §4]. So the cloud merge must be safe at any moment. Apply it only on the title screen or between rooms, never in the middle of a puzzle.
- Play Games is not our account system [R2 §4]. We make no accounts of our own.

### 2.2 Achievements

The exact list, names and texts belong to `02_GAME_DESIGN.md`.

| Point | Plan |
|---|---|
| Number | About 15: **13 visible + 2 hidden**. The rule is at least 10 visible [R2 §4]. |
| First hour | At least 4 visible ones that every player gets (tutorial and case 1) [R2 §4]. |
| Early pace | No more than one in the first 5 minutes [R2 §4]. |
| Hidden | Only for story spoilers. |
| Incremental | 2 only, for example "clues found" and "ghosts helped". The rest unlock once. |
| Names | Unique name and clear description. All must be possible to earn [R2 §4]. |
| Icons | One unique 512x512 PNG each [R2 §4]. Drawn by us (SVG → PNG). Readable at very small size. Hidden ones need an icon too. |
| Points | Maximum 2,000 in total, maximum 200 each, multiples of 5 ([achievements page](https://developer.android.com/games/pgs/achievements)). [Our choice] use about 1,000 now and keep the rest for new cases. |
| If 1.0 has fewer cases | The owner may ship tutorial + 1–2 cases first. Then every achievement in the list must still be earnable in that release. |

Code rules:
- Keep achievement progress in the local save. After every sign-in, send all earned ones again. Then offline play and late sign-in lose nothing.
- No achievement for watching ads or buying. [Our choice]

### 2.3 Cloud save (Saved Games)

Saved Games still works in v2. Limit: 3 MB data, 800 KB cover picture [R2 §4]. It must be switched on in Play Console.

**What is in the save** (one JSON file, one slot, name `progress`)

| Data | How two copies are merged |
|---|---|
| Save format version, player id | Newer format wins. Never overwrite a save with a newer format than the game knows. |
| `resetCount` (goes up when the player erases progress) | The higher number wins completely. |
| Finished cases, best result per case | Keep all finished cases and the best result. |
| State of each open case (room, clues, items, solved puzzles, random codes, a progress number) | Per case: a finished case beats an open one. Else the higher progress number wins. A case state is never mixed from two phones. |
| Opened hints and skipped puzzles | Keep all from both. |
| Point records: each gain and each spend has its own unique id | Join both lists. The same id counts once. Balance = gains − spends (never shown below 0). |
| Owned decorations | Keep all. |
| Office layout, journal read marks | From the newer copy. |
| Achievement progress | Keep the highest. |
| Daily reward date and count, ad counters | The later date and higher count. |
| Play time | The larger number. |

Settings like sound and language stay **only on the phone**. "Remove ads" is **not** trusted from the save. It comes from Google Play (section 5).

**Size:** expected under 50 KB for 6 cases. This is an estimate. Add a test that fails above 500 KB. If the point records grow large, sum the old ones.

**When the game saves on the phone:** after every clue, item, puzzle, hint, point change or finished case, and when the app goes to the background. Use atomic writes (GameKit `AtomicFile`).

**When it uploads** [Our choice]:
- when a case is finished;
- when the app goes to the background and something changed;
- after spending points or opening a hint (at most once per 60 seconds);
- after a sign-in, once the merge is done.

Without internet, Play Games keeps the save on the phone and syncs later [R2 §4] ([saved games guide](https://developer.android.com/games/pgs/android/saved-games)).

**Conflict rule in plain words:** "Keep everything you have earned. A finished case is never lost. For a case in progress, the one that is further wins."

- Use `OpenWithManualConflictResolution` and our merge ([Unity saved games](https://developer.android.com/games/pgs/unity/saved-games)). Do **not** use "most recent wins" or "longest play time wins" alone.
- A conflict can appear again after solving one. Repeat, with a maximum of 10 tries (saved games guide). If it still fails, keep the local save and try next time.
- If another Google account signs in on the same phone, do not mix the two players. Keep one local file per player id. Guest progress goes to the first account only.
- Cloud data that is broken or cannot be read: ignore it, keep local, log it.

**Cover picture, description, play time:** send all three [R2 §4]. Picture: a small in-game image made by us, not a real screen capture. Description: "Case 2 – 45% – 3 h 10 m".

**What the player is told**
- Settings: "Cloud backup: on, last saved 5 min ago" or "Cloud backup: off. Your progress is saved on this phone."
- When cloud data adds progress: a short message "Your progress was restored." No conflict questions.
- "Erase progress" asks twice and says it also resets the cloud backup.

### 2.4 Fully offline

The whole game plays. Local save works. No sign-in, no popups. Achievements are kept locally and sent later. Cloud upload waits. No ads load (section 3.3 says what happens). Buying is not possible; an already bought "remove ads" keeps working from the local cache.

---

## 3. AdMob

### 3.1 Placements

| # | Placement | Type | Reward | Limit [Our choice] | With "remove ads" |
|---|---|---|---|---|---|
| A | Hint window, level 2 or 3 | Rewarded (or pay points) | That hint level, saved forever | One ad per hint | Hint is free at once. No video. |
| B | Daily reward screen | Rewarded | Doubles today's reward | 1 per day | Doubled at once. |
| C | Office, "Free points" | Rewarded | A fixed number of points (set in `07_ECONOMY.md`) | 5 per day | Points at once, same limit. |
| D | After a case's **results screen** | Interstitial | none | Max 1 per finished case | Never shown. |

Level 1 hint is always free. A puzzle skip costs points (`02`/`07` may decide more; any new ad placement needs this document updated).

**Rules for rewarded ads** [R2 §3]
- The player must tap. Saying no never blocks play.
- The button shows the action and reward before the ad: "Watch a video: +1 hint".
- Always give the promised reward. Rewards are fixed, never random. They stay inside the game.
- No extra pushing with text or icons.

**Rules for the interstitial** [R2 §3]
- Order: case story ends → results screen → player taps "Continue" → ad → case menu. The player then chooses the next case.
- Never at launch or exit, never during play, never between "Next case" and the case opening, never two in a row.
- Never in the tutorial, including after its results screen. [Our rule]
- [Our choice] Also skip it: when replaying a finished case; if any full-screen ad was shown in the last 10 minutes; if the ad is not already loaded. Never make the player wait for it.

**Honest note:** with 6 cases, one player sees at most about 5 interstitials. Income from D will be very small. Do not add more placements to fix this without the owner.

### 3.2 "Remove ads"

After purchase there are **no ads at all**. A, B and C give the reward at once, with the same limits. A is unlimited. Players dislike ads after paying (`01_RESEARCH.md` B4). [Our choice] R2 §5 advised that optional ads *can* stay; we choose not to. The economy designer must check that free hints for buyers do not break the points system.

For buyers, do not load ads at all.

### 3.3 Loading and failure

**Loading** ([rewarded guide](https://developers.google.com/admob/unity/rewarded))
- Initialise once, after the consent step. Set age and rating first [R2 §3].
- Preload one rewarded and one interstitial. An ad is used once. Load the next one after it closes.
- A loaded ad expires after one hour. Reload it.
- After a failed load, retry with growing waits (30 s, 2 min, 10 min), and again when internet returns. No fast loops.
- Ad callbacks can come on a background thread. Move them to the Unity main thread with `MobileAdsEventExecutor` ([quick start](https://developers.google.com/admob/unity/quick-start)).
- Pause game sound and timers during an ad. Save the reward at once when the reward callback fires.

**What the player sees** [Our choice]

| Situation | Hint (A) | Daily double (B) / Free points (C) |
|---|---|---|
| Ad ready | "Watch a video: +1 hint" | "Watch a video: …" |
| No ad (offline, no fill) | "No video right now. **Free backup hint** (2 left today)". After 2: "Use points, or try again later." | Button says "No video right now". The daily base reward is still given. The daily double stays open until the day ends. The limit is not used up. |
| Ad fails to open after the tap | Give the hint. Does not use a backup hint. | Give the reward. |
| Player closes the video early | No reward. "Video closed early. No reward this time." They can try again. | Same. |
| App is closed or crashes during the ad | No reward unless the reward callback already fired. | Same. |

Airplane mode can give 2 free hints a day. We accept this.

The interstitial (D) fails silently. Go straight to the case menu.

### 3.4 Age and content settings (13+)

- Choose 13-15, 16-17 and 18+ in Play Console. Nothing under 13 [R2 §1, §2].
- Set `MaxAdContentRating` to **PG** before the SDK starts [R2 §3]. Also set the same limit in the AdMob console. Ads must fit our content rating [R2 §3].
- Set `AgeRestrictedTreatment` to `Unspecified` before start [R2 §3]. [Our choice] We do not ask the player's age, and Google's pages do not explain what `Teen` changes ([Android targeting](https://developers.google.com/admob/android/targeting)). **The owner should confirm this**, see the India risk in section 9. Keep it in one config value.
- Do not use the old `TagForChildDirectedTreatment` or `TagForUnderAgeOfConsent` ad settings [R2 §3].
- Store art and text must not look made for children [R2 §2].
- No mediation in 1.0. [Our choice] It adds more SDKs and more data to declare.

### 3.5 Test ids

Use only test ids in development [R2 §3].

| Item | Test id (Android) | Source |
|---|---|---|
| App id | `ca-app-pub-3940256099942544~3347511713` | [quick start](https://developers.google.com/admob/android/quick-start) (not in R2) |
| Rewarded | `ca-app-pub-3940256099942544/5224354917` | [R2 §3] |
| Interstitial | `ca-app-pub-3940256099942544/1033173712` | [R2 §3] |

- The closed test build also uses **test ids**. [Our choice] Testers cannot then click real ads by mistake.
- Before release, add the owner's phones as AdMob test devices. Never tap your own live ads. (AdMob invalid traffic rule: not verified in R2.)

### 3.6 app-ads.txt

- Needed: new AdMob apps do not serve fully until this is verified [R2 §3].
- The file must be at the **root** of the developer website named in the store listing: `https://site/app-ads.txt` ([AdMob help](https://support.google.com/admob/answer/9363762)).
- The line is copied from AdMob (Apps → app-ads.txt). Checking can take 24 hours or more (same page).
- **Free way:** a GitHub Pages **user site**. Make a public repository named `<username>.github.io`. A project site (`…github.io/name`) will not work, because AdMob looks only at the host name. Each account has one user site ([GitHub](https://docs.github.com/en/pages/getting-started-with-github-pages/what-is-github-pages)).
- GitHub Pages is not meant for running a shop or online business ([limits](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits)). A small info page with a privacy policy sells nothing there.
- **Not verified:** that AdMob accepts a `github.io` host, and that Pages is free for this account. Test with "Check for updates" in AdMob. Backup: Firebase Hosting (named on the AdMob help page).

---

## 4. Consent and privacy

### 4.1 UMP flow

EEA, UK and Swiss players need a consent message from a certified tool. Google's UMP SDK does this [R2 §3]. It comes inside the Google Mobile Ads Unity plugin (check this in the smoke test).

At **every** app start ([UMP for Unity](https://developers.google.com/admob/unity/privacy)):
1. `ConsentInformation.Update(...)`.
2. `ConsentForm.LoadAndShowConsentFormIfRequired(...)`. Show it on the title screen, not over play.
3. If `ConsentInformation.CanRequestAds()` is true: set age and rating, initialise ads, preload. Do this only once.
4. If it fails (for example offline): play on. No ads this time unless `CanRequestAds()` is already true.

- **Privacy options button:** Settings → "Privacy options". Show it when `PrivacyOptionsRequirementStatus` is `Required`. It calls `ConsentForm.ShowPrivacyOptionsForm` [R2 §3] (same page).
- "No" to consent must not limit the game. Rewards still work. If no ad can be served, section 3.3 applies.
- Test with debug geography on a test device. Remove debug code before release (same page).
- "Remove ads" buyers: no ads load, so we skip the consent form for them. Keep the Privacy options button working. [Our choice; check that this is acceptable before release]

### 4.2 Privacy policy

Required in Play Console and inside the game [R2 §6]. Host it on the same free site. Link it from Settings.

It must say, in plain words:
- who we are and a contact email;
- what AdMob, Play Games, Unity IAP and our game collect, and why, with links to Google's and Unity's policies;
- that our progress file stays on the phone and in the player's own Google Play Games account;
- that we run no server and no accounts of our own;
- that the game is for ages 13+;
- how to delete data (4.4) and how to change ad consent.

### 4.3 Data safety form (our expected answers)

SDK data counts as our data [R2 §6]. **Check against the SDK pages again with the final versions.**

| Data type | From | Collected | Shared | Purpose |
|---|---|---|---|---|
| Approximate location (from IP) | AdMob, Unity IAP | Yes | Yes (AdMob) | Ads, fraud prevention, analytics, app function |
| App interactions | AdMob, Play Games | Yes | Yes (AdMob) | Ads, analytics, app function |
| Crash logs and diagnostics | AdMob, Play Games, Unity IAP | Yes | Yes (AdMob) | Analytics, app function, fraud prevention |
| Device or other ids (advertising id, app set id) | AdMob, Unity IAP | Yes | Yes (AdMob) | Ads, analytics, fraud prevention |
| User / personal ids (player id) | Play Games, Unity IAP | Yes | No | App function, analytics |
| Purchase history | Unity IAP | Yes | No | App function, analytics |
| Game progress, achievements, save picture | Play Games | Yes | No | App function |

| Question | Answer |
|---|---|
| Encrypted in transit? | Yes [R2 §6] |
| Can users ask for deletion? | Yes, by the ways in 4.4 |
| Account creation in the app? | No. (That Play Games sign-in does not count is **not verified** [R2 §6, §9].) |

Sources: AdMob and Play Games rows [R2 §6]. Unity IAP rows: [Unity IAP data safety](https://docs.unity.com/en-us/iap/privacy-and-consent/google-play-data-safety). The mapping of Play Games data to form categories is our reading (**not verified**). "Required or optional" per row: decide while filling the form.

Also: turn off Unity Analytics and crash reporting we do not use. Check that the Unity engine adds nothing else to declare (**not verified**).

The ads SDK adds the advertising id permission. Play Console will likely ask for an **advertising ID declaration** (**not verified**, not in R2).

### 4.4 Data deletion

The policy and Settings → "Your data" say [R2 §6 requires that we explain this]:
1. **Progress on the phone:** Settings → Erase progress, or uninstall.
2. **Cloud save and achievements:** in the Google Play Games app or Google account settings, delete the data for this game. The exact menu path is **not verified**; test it and write the real steps.
3. **Ad data:** reset or delete the advertising id in Android settings. Change consent with Privacy options.
4. **Anything else:** email us. We answer within 30 days [Our choice]. We hold no player data ourselves, so we explain where it is.

Unity IAP offers no deletion through its SDK ([same Unity page](https://docs.unity.com/en-us/iap/privacy-and-consent/google-play-data-safety)). The policy should point to Unity's privacy contact.

---

## 5. Billing: "Remove ads"

### 5.1 Product

| Point | Plan |
|---|---|
| Product id | `remove_ads`. Lowercase. It can never be changed or used again. (ID rules: [Play help](https://support.google.com/googleplay/android-developer/answer/1153481), seen only in search results.) |
| Type | One-time, non-consumable |
| Price | **USD 2.99**, **INR 149** |

**Why this price**
- Ghost Case, the closest rival, sells a premium version at $2.99 that removes all ads and adds a secret scene (`research/R3_game_teardowns.md`, section 2).
- Other small mystery games show $1.99 to $2.99 for remove ads (App Store pages found by search, not Google Play; not verified).
- Paid games in this area are $3.29 to $6.99 (`research/R1_competitors.md`). We are new and have less content, so we should not ask more than $2.99.
- INR 149 is our judgement. It is well under a straight money conversion, for Indian buyers. **No rival rupee price was verified.** The owner can check the Ghost Case price on an Indian phone.
- Other countries: let Play convert, then look over the list.

Our share: about 85% before tax, if the account is in the 15% tier [R2 §5].

Always show the price string that comes from the store. Never type a price in the game.

### 5.2 Purchase flow

Use Unity IAP 5.4 or newer [R2 §5]. API names: [Unity IAP purchases](https://docs.unity.com/en-us/iap/purchases).

1. At start: `Connect()`, fetch the product, `FetchPurchases()`.
2. Buy → `OnPurchasePending`: switch ads off, save it, then `ConfirmPurchase`. This is the acknowledgement. Without it within **3 days** Google refunds [R2 §5]. Never consume it.
3. **Pending** (for example cash payment) → `OnPurchaseDeferred`: give nothing yet. Show "Payment pending. Ads will stop when the payment is complete." [R2 §5]
4. Cancel or failure: return to the shop. No scary message.
5. **New phone:** `FetchPurchases()` at each start gives it back [R2 §5]. Also a "Restore purchase" button in the shop and Settings.
6. **Offline:** use the last known state stored on the phone.
7. **Refund:** if a successful store check no longer shows the purchase, turn ads on again. Never do this after a failed or offline check.
8. No server check in 1.0. [Our choice] Some cheating is possible. We accept it.

Remove ads is tied to the Google account that bought it, not to Play Games sign-in. It must work without sign-in.

### 5.3 What the shop screen must say

> **Remove ads — {price}**
> One payment. No subscription.
> • No ads between cases.
> • Reward buttons give your reward at once, with no video. Daily limits stay.
> • Stays yours on a new phone with the same Google account.
> [Buy] [Restore purchase]

After buying: "Ads removed. Thank you!" No countdown, no pressure text.

---

## 6. Unity packages, versions, ids

Unity 6000.3.30f1. Scripting IL2CPP, 64-bit ARM included.

| Package | Version | Install | Not verified | Test that settles it |
|---|---|---|---|---|
| [Play Games plugin](https://github.com/playgameservices/play-games-plugin-for-unity/releases) `play-games-plugin-for-unity` | v2.3.0 (native `play-services-games-v2` 22.1.0) [R2 §4] | `.unitypackage`; try batch mode `-importPackage` | Support on Unity 6000.3; release year [R2 §9] | Smoke test: build, sign in with a tester on a real phone, unlock one achievement, write and read one save. |
| [Google Mobile Ads Unity](https://github.com/googleads/googleads-mobile-unity/releases) `com.google.ads.mobile` | 11.8.0 (Android SDK 25.6.0). Needs Unity 2022.3+, min Android 24. Release year not shown. Not in R2. | OpenUPM entry in `Packages/manifest.json` ([quick start](https://developers.google.com/admob/unity/quick-start)) | Works on 6000.3 with the Play Games plugin | Same build: show a test rewarded ad, a test interstitial and the debug EEA consent form. |
| External Dependency Manager | Comes with the two above | automatic from 11.7.0 (quick start) | Two copies or versions of it may clash. This is our main technical worry. | Import both plugins, resolve, build twice from a clean `Library`. No duplicate class errors. |
| Unity IAP `com.unity.purchasing` | 5.4.x (5.4.4 is dated 2026-10-02; uses Billing 9.0.0) [R2 §5] | Package manager | Whether a newer version exists [R2 §9]; build together with the others | Buy `remove_ads` with a license tester from the internal test track. |
| GameKit `save`, `services` | local | path reference | `services` is empty | Unit tests. |

Set **min Android SDK 24** (both Google plugins need it: [R2 §4] and the ads releases page). Pin exact versions. Record them in `03_ARCHITECTURE.md`.

If the Play Games plugin fails on 6000.3: keep the fake service, try an older plugin release or a small native bridge. The game still ships without cloud save, but then we lose a fixed feature, so tell the owner.

### Ids and keys rule

- **Real ids, keys, passwords and the keystore never go into git** (`STUDIO_LOOP.md` section 7).
- The repo has `service_ids.example.json` with **test** ids and fake placeholders.
- Real values live in `service_ids.local.json` (in `.gitignore`), outside `Assets` if possible.
- A build script writes the values where the plugins need them: the AdMob app id in `GoogleMobileAdsSettings.asset`, the Play Games app id and achievement ids in the generated manifest and constants file. Git-ignore those generated files, or commit them only with test values.
- A release build **fails** if any test id is still in it. A debug build **fails** if a real ad id is in it.
- Keep two backup copies of the upload keystore outside this PC.

---

## 7. Build and release checklist

**Build**
- [ ] Target API 36 or higher [R2 §6].
- [ ] Android App Bundle, IL2CPP, ARM64.
- [ ] 16 KB pages: check **every** native library in the built app [R2 §6] ([guide](https://developer.android.com/guide/practices/page-sizes)).
- [ ] Billing 8 or newer (Unity IAP 5.4+) [R2 §5].
- [ ] Memory tested on a cheap phone. DEX size checked (limit 50 MB before shrinking is required) [R2 §6].
- [ ] No test ids and no debug consent code in the production build. No real ids in git.

**Play Games**
- [ ] 10+ visible achievements, 4 in the first hour, 512x512 icons [R2 §4].
- [ ] Cloud save with picture, description, play time and conflict handling [R2 §4].
- [ ] Play Games settings published **before** the game ([setup page](https://developer.android.com/games/pgs/console/setup)).
- [ ] SHA-1 of the **Play app signing** key added as a credential, or sign-in fails in store builds (same page).

**Store and declarations**
- [ ] Target audience 13+ [R2 §2].
- [ ] Ads declaration: contains ads. In-app purchases [R2 §6].
- [ ] Content rating (IARC) form, answered truthfully. Our estimate about PEGI 7; not promised [R2 §6].
- [ ] Data safety form and privacy policy link [R2 §6].
- [ ] AI-made store pictures declaration, if it applies [R2 §6]. Our art is made by an AI writing code, so decide this carefully (`01_RESEARCH.md` B5).
- [ ] Trader status declaration [R2 §6].
- [ ] Developer website and `app-ads.txt` [R2 §3].

**Testing before production** [R2 §6]
- [ ] Closed test with at least **12 testers**, opted in **14 days in a row**. Invite 15–20.
- [ ] Then apply for production access and answer the questions. Review usually takes 7 days or less.

---

## 8. What only the owner can do

Never send passwords, keystore files or payment details in chat. Ids can go into the local file from section 6.

| # | Step | When |
|---|---|---|
| 1 | Confirm the audience is 13+ and pick the final name (check it, see `research/D2_names.md`). | Gate 1 |
| 2 | Choose the **package name** (for example `com.yourstudio.gamecode`). It can never change. Use a code word, not the game title. Check the studio name too. | Before the first upload |
| 3 | Play Console: finish account and identity checks, payments profile (needed to sell), tax details, trader status, 15% fee tier check. | Now (checks can take days) |
| 4 | Collect 15–20 testers with Google accounts and Android phones. Keep the list private, not in git. | Start now, use in step 14 |
| 5 | Play Console: **Create app** (type: Game). | Start of Phase 2 or 3 |
| 6 | Create the upload key with the engineer's steps. Back it up. Upload the first build to **Internal testing**. Accept Play App Signing. | Start of Phase 5 (earlier for the smoke test if possible) |
| 7 | Play Console → Grow users → Play Games Services: create the project. Set up the Google Cloud OAuth consent screen. Add Android credentials for **both** SHA-1 keys (Play app signing and upload/debug). Switch on Saved Games. Add yourself and testers. | Phase 5, before sign-in tests |
| 8 | Add the achievements and icons (we give a table and files). Copy the Android resource text to the local file. | Phase 5 |
| 9 | Create the free website (GitHub Pages user site) with the privacy policy and a contact email. Use an email made for the studio, because it is public. | Before the closed test |
| 10 | Create the AdMob account and app. Create 1 rewarded and 1 interstitial unit. Set max rating PG. Create the consent message (EEA/UK/CH) with the privacy policy link. Add payment details. | End of Phase 5 (Gate 3) |
| 11 | Play Console: create the product `remove_ads` with price USD 2.99 / INR 149, activate it. Add license testers. Needs a build with billing already uploaded. | Phase 5 |
| 12 | Put `app-ads.txt` on the site. Add the website to the store contact details. Link the app in AdMob after it is listed. | Before release; final check after listing |
| 13 | Fill in Data safety, content rating, target audience, ads and other declarations; store listing (we write drafts). | Before the closed test |
| 14 | Start the **closed test**: 12+ testers, 14 days. Then apply for production. | Phase 7 |
| 15 | Publish the Play Games settings, then publish the game. | Release |

All accepting of terms is done by the owner.

---

## 9. Risks and open questions

**Risks** (most serious first)

1. **Plugins do not build or work on Unity 6000.3**, or their dependency tools clash [R2 §4, §9]. Fix: step 0 early.
2. **Release is slow or blocked:** 12 testers for 14 days, account checks, review [R2 §6]. Fix: collect testers now.
3. **India's data law (DPDP).** As we understand it, it treats people **under 18** as children and limits tracking and targeted ads for them. Main duties start about May 2027 ([PIB note](https://static.pib.gov.in/WriteReadData/specificdocs/documents/2025/nov/doc20251117695301.pdf), seen only in search results). This could affect our 13–17 players. **Not verified, not in R2** [R2 §9]. Get advice before release. A cautious option: non-personalised ads for everyone in India, or for all.
4. **Lost or wrong progress** from a bad merge. Fix: merge tests and a two-phone test.
5. **Google says our art appeals to children** [R2 §2, §9]. Then we must change pictures or go mixed audience (age screen, child ads, optional sign-in).
6. **Very low income.** Install forecast is small (`research/R1_competitors.md`) and ads are few.
7. **Sign-in works in testing but fails from the store** because of the wrong SHA-1.
8. **Ads not serving** because `app-ads.txt` on a free host is not accepted.

**Open questions**
- Owner: 13+ confirmed? Version 1.0 with all 5 cases or fewer?
- Owner: agree that "remove ads" also removes the videos (rewards given free)?
- Owner: is a public contact email fine? (In the EU, trader contact details may be shown; not verified [R2 §6].)
- Designer: points price of hints and skips, daily limits (`07_ECONOMY.md`).
- Engineer: min SDK 24 is fine for the target cheap phones?
- Later list (not in 1.0): leaderboards (never planned), mediation, analytics, crash reporting tool, Level Up programme [R2 §4].
