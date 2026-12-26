# R2: Google rules for our game

All pages were checked on **2026-12-26**. Most pages show no "last updated" date. Dates are given where the page shows one.
This is a summary of rules, not legal advice.
Pages were mostly read through a fetch tool that summarises them. Read the real page again before release.

## 1. Summary

1. **Advice: target 13+ (13-15, 16-17, 18+). Do not tick any group under 13.**
2. Then draw it for teens and adults. Childish art or young characters in store pictures can get the app rejected.
3. If we tick under 13: certified ad SDKs only, no personalised ads for children, strict ad formats, and Play Games sign-in limits.
4. Show the between-case ad **after** the results screen. Never after the player taps "Next case" and before the case opens.
5. Rewarded ads must be the player's choice, with the reward shown before the ad.
6. EEA, UK and Swiss players need a consent message (UMP SDK).
7. Use Unity IAP 5.x (Play Billing 8 or newer), target API 36, and support 16 KB pages.
8. A new personal account needs a closed test: **12 testers for 14 days in a row**. Plan for this early.
9. Play Games Services: use v2. Saved Games still works. We need at least 10 achievements.

## 2. Target audience and Families policy

### The rules

**Who decides.** We pick age groups in Play Console. Google checks if the choice is true. We may pick more than one group only if the game really suits each one. [Target audience page](https://support.google.com/googleplay/android-developer/answer/9867159) (checked 2026-12-26)

**13+ only.** The Families policy does not apply. The normal Play rules still apply. But if the listing uses childish animation or young characters, Google may reject the app. We then remove those pictures, or add under-13 and follow the Families policy. [Same page](https://support.google.com/googleplay/android-developer/answer/9867159) (checked 2026-12-26)

**Under 13 included.** The [Families policy](https://support.google.com/googleplay/android-developer/answer/9893335) applies (checked 2026-12-26):
- Content, store answers, Data safety form and content rating must suit children.
- Ads to children, or to users of unknown age, must use a **Families Self-Certified Ads SDK**. No interest-based ads and no remarketing for them.
- Do not send the advertising ID and similar device IDs from children or unknown-age users. Child-only apps should not request the AD_ID permission.
- Do not require precise location or the phone number.

**Mixed audience** means children and older users together. It needs:
- A **neutral age screen**. The player types the birth date freely. No preset adult date. No text that says which age is needed. ([Target audience page](https://support.google.com/googleplay/android-developer/answer/9867159))
- Before the age is known, treat the player as a child.
- SDKs not approved for children must be behind the age screen, or collect no child data. The player must not need them to use the game. ([Data practices](https://support.google.com/googleplay/android-developer/answer/11043825), checked 2026-12-26)

**Play Games Services and children.** This is important for us.
- An app made **mainly for children** should not use Google Sign-In or Play Games Services.
- A **mixed audience** app may offer it only as optional. The whole game must work without it.
- Source: [Google API Services User Data Policy](https://developers.google.com/terms/api-services-user-data-policy), last updated 2024-02-15 (checked 2026-12-26).

**Ad rules for children** ([Families policy](https://support.google.com/googleplay/android-developer/answer/9893335), checked 2026-12-26). These apply to child-only apps, and to child or unknown-age users in mixed apps:
- No full-screen ad right at app launch.
- No ad (also rewarded) that cannot be closed after **5 seconds**.
- No ad without a clear close button. No ad walls or offerwalls.
- Only one ad placement on a screen.
- Ads must look different from the game. No tricks that cause accidental taps.
- No shocking or emotional pressure to watch ads or to buy.
- Game coins must be clearly different from real money.

**Certified ad SDKs.** AdMob (`play-services-ads` 19.0.0 or newer) is on the list. Unity Ads 4.0.1 or newer is also on it. [SDK list](https://support.google.com/googleplay/android-developer/answer/12955712) (checked 2026-12-26). Any mediation partner must also be certified.

**AdMob settings for child requests:** age treatment = child, max ad content rating = G. [AdMob Families help](https://support.google.com/admob/answer/6223431) (checked 2026-12-26)

**Ads must match the content rating**, even for 13+ apps. [Content rating rules](https://support.google.com/googleplay/android-developer/answer/9859655) (checked 2026-12-26)

### What wrong labelling costs
- Rejected submissions or updates, and extra review time (up to 7 days or more).
- Removal or suspension of the app for false information. ([Families policy](https://support.google.com/googleplay/android-developer/answer/9893335), [content ratings](https://support.google.com/googleplay/android-developer/answer/9859655))
- For a solo developer, a suspension can also put the whole account at risk. This is my judgement, not a quoted rule.
- Child privacy laws (for example COPPA in the US) can apply too. That is a legal question.

### What it means for our game

| Choice | Work | Risk |
|---|---|---|
| **13+ (advised)** | Least. Normal AdMob, Play Games allowed. | Google may say the art appeals to children. |
| Mixed audience | Age screen, child ad setup, optional sign-in, two ad paths, strict formats. | Easy to get wrong. |
| Under 13 only | No Play Games Services. Child ads only. | Loses cloud save and achievements. Less ad money. |

Why 13+: our game has ghosts, rewarded ads, sign-in and cloud save. All are simpler for 13+. A family can still enjoy a gentle game. But the choice must be **honest**:
- Adult or teen detective. No child hero.
- Art with an older style (moody, storybook for grown-ups), not nursery style.
- Store text and pictures do not speak to children.
- The plan includes a 13-year-old test player ("Riya"). She is fine for testing clarity. But if we design or advertise **for** 10-year-olds, then children are our audience and we must declare them.

If Google rejects us for child appeal, we change the pictures first. Going mixed audience is the second option. It is cheaper if we plan the code for it now: keep age treatment and sign-in behind one setting.

## 3. AdMob rules

### Rewarded ads
Source: [AdMob rewarded ad policy](https://support.google.com/admob/answer/7313578) (checked 2026-12-26)
- The player must choose to watch. Saying no must not block normal play.
- Show the action and the reward **before** each ad. If many ads give one reward, say how many.
- Always give the promised reward.
- No cash, gift cards or crypto as rewards. Rewards work only inside our game and cannot be transferred.
- Random rewards need the odds shown before the ad.
- Do not push the player with extra text or icons.

**For us:** button text like "Watch an ad: +1 hint". Keep rewards fixed, not random.

### Interstitial ads
Sources: [Play Ads policy](https://support.google.com/googleplay/android-developer/answer/9857753), [AdMob disallowed interstitials](https://support.google.com/admob/answer/6201362) (both checked 2026-12-26)

Not allowed:
- At app load or app exit.
- Unexpected ads, when the player is doing something else.
- During play, at the start of a level, or at the start of a new content part (for example after a button tap and before the action happens).
- Full-screen ads that cannot be closed after 15 seconds. (After a score screen they may be longer. Under 13: see the 5 second rule.)
- More than one interstitial for every two user actions, or two in a row.
- Ads outside the app, or triggered by Home or Back to exit.

**For us:** case ends, story ends, results screen, then the ad, then the case menu. Load the ad early so it does not appear late. Never in the tutorial (our own rule).

### Child and consent tags (Unity)
Source: [AdMob Unity targeting](https://developers.google.com/admob/unity/targeting) (checked 2026-12-26)
- Set `RequestConfiguration.AgeRestrictedTreatment` to `Child`, `Teen` or `Unspecified`, **before** the SDK starts.
- The old `TagForChildDirectedTreatment` and `TagForUnderAgeOfConsent` are deprecated.
- Set `MaxAdContentRating` to `G`, `PG`, `T` or `MA`.
- **For us:** use `PG` as the maximum (my advice). Use `G` for any child request.

### Consent for EEA, UK and Switzerland
- We need valid consent for personalised ads and cookies or local storage. We must keep records, list the partners and let users change their choice. [EU user consent policy](https://www.google.com/about/company/user-consent-policy/) (checked 2026-12-26)
- Personalised ads need a certified consent tool with IAB TCF. EEA and UK since 2024-01-16, Switzerland since 2024-07-31. [AdMob CMP rules](https://support.google.com/admob/answer/13554116) (checked 2026-12-26)
- Google's **UMP SDK** does this. Create the message in AdMob. [Help page](https://support.google.com/admob/answer/10113207) (checked 2026-12-26)
- Ask for the consent status at each app start. Add a "Privacy options" button in Settings (`ShowPrivacyOptionsForm`). [UMP for Unity](https://developers.google.com/admob/unity/privacy/gdpr) (checked 2026-12-26)

### Test ad unit ids (Android)
Source: [AdMob Unity test ads](https://developers.google.com/admob/unity/test-ads) (checked 2026-12-26)
- Rewarded: `ca-app-pub-3940256099942544/5224354917`
- Interstitial: `ca-app-pub-3940256099942544/1033173712`

Use only these in development. Put real ids in just before release.

### app-ads.txt
New AdMob apps cannot fully serve ads until verified with an `app-ads.txt` file. The store listing needs a developer website, and the file sits at its root. [AdMob help](https://support.google.com/admob/answer/14538460) (checked 2026-12-26, seen through search results). **The owner needs a small website.**

## 4. Google Play Games Services

**Version.** Use **v2**. v1 is deprecated. New games cannot publish with v1. v1 shuts down in June 2027. [Deprecation schedule](https://developer.android.com/games/pgs/deprecation) (checked 2026-12-26)

**Sign-in.** It happens automatically and silently at game start. No sign-in button is needed for this. A player without a profile is asked to create one. We can switch that prompt off and ask later, for example after the tutorial. If sign-in fails, offer a button (`ManuallyAuthenticate`). [Authentication](https://developer.android.com/games/pgs/platform-authentication), [Unity guide](https://developer.android.com/games/pgs/unity/unity-start) (checked 2026-12-26)

Google says not to use Play Games as the game's main account system. **For us:** save locally first. Use Play Games only for achievements and cloud backup. The game must work fully without it.

**Saved Games (cloud save).** Still supported. No deprecation notice was found for it in v2. Limit: 3 MB data, 800 KB cover image. The game must handle save conflicts. Offline saves sync later. [Saved Games guide](https://developer.android.com/games/pgs/android/saved-games) (checked 2026-12-26)

**Leaderboards.** Supported. Not needed for a story game.

**Unity plugin.** Official plugin: [play-games-plugin-for-unity](https://github.com/playgameservices/play-games-plugin-for-unity/releases). Latest release seen: **v2.3.0** (29 September; the page shows no year, likely 2026). It uses `play-services-games-v2` 22.1.0. Version 2.2.0 raised the minimum Android SDK to 24. The docs only say "Unity 2017.4 or higher" ([overview](https://developer.android.com/games/pgs/unity/overview)). **Unity 6000.3 support is not stated. We must test it early.** (checked 2026-12-26)

**Quality checklist** ([page](https://developer.android.com/games/pgs/quality), checked 2026-12-26). "Required" items:
- Start the SDK and check sign-in.
- Back up progress to the cloud, keyed to the Play Games ID.
- At least **10 visible achievements** across the whole game.
- At least **4** that every player can get in the first hour.
- Each has a unique name, clear description and unique 512x512 icon. All can be earned.
- Saved games have a cover screenshot, description and play time, and can be loaded.

Good practice: 40+ achievements, and not more than one in the first 5 minutes.

**Level Up programme** is optional. It asks for more (for example Play Games reward offers). Games mainly for under-13 are exempt from several items. [Guidelines](https://developer.android.com/games/guidelines) (checked 2026-12-26). We can skip it for version 1.0.

## 5. Google Play Billing

**Library version.** Version 7 ended for new apps on 2026-08-31 (extension to 2026-11-01, now past). So we need **8 or newer**. Version 8 works until 2027-08-31, version 9 until 2028-08-31. [Deprecation FAQ](https://developer.android.com/google/play/billing/deprecation-faq) (checked 2026-12-26)

**Unity IAP.** 5.0 uses Billing 8.0.0, 5.2 and 5.3 use 8.3.0, **5.4.0 and newer use 9.0.0**. Version 5.4.4 is dated 2026-10-02. Use 5.4 or newer. [Unity IAP changelog](https://docs.unity3d.com/Packages/com.unity.purchasing@5.4/changelog/CHANGELOG.html) (checked 2026-12-26)

**"Remove ads" (non-consumable).** Source: [Billing integration](https://developer.android.com/google/play/billing/integrate) (checked 2026-12-26)
- Acknowledge the purchase within **3 days**, or Google refunds it. Do not consume it.
- At each start, ask Play for past purchases, so a new phone gets it back.
- A "pending" purchase gets nothing until it is paid.
- It must go through Google Play Billing.

**Say clearly in the shop** if "remove ads" removes only the forced ad. Optional rewarded ads can stay. (My advice.)

**Service fee.** Source: [Service fees](https://support.google.com/googleplay/android-developer/answer/112622), [rollout dates](https://support.google.com/googleplay/android-developer/answer/16954621) (checked 2026-12-26)
- Buyers in markets with the new structure (the US, UK and EEA, seen in secondary sources): first 1M USD per year = 10% + 5% billing fee = **15%**.
- Other markets, including India, until **2027-09-30**: **15%** on the first 1M USD in the "15% tier", 30% above.
- So for us it is about 15%. Check in Play Console that the account is enrolled in the 15% tier.

## 6. Release rules

**Testing for new personal accounts.** For personal accounts created after 2023-11-13: a closed test with at least **12 testers**, opted in for **14 days in a row**, before asking for production access. Then questions about the test, the game and readiness. Review usually takes 7 days or less. [Testing rules](https://support.google.com/googleplay/android-developer/answer/14151465) (checked 2026-12-26). Ask more than 12 people, in case some leave.

**Target API.** New apps and updates must target **Android 16 (API 36)** since 2026-08-31. A higher level will likely be required around August 2027 (my expectation from the yearly pattern). [Target API](https://support.google.com/googleplay/android-developer/answer/11926878) (checked 2026-12-26)

**16 KB page size.** Apps targeting API 35+ must support 16 KB pages on 64-bit devices. The page says that from **2027-02-01**, updates without support cannot be released. [16 KB guide](https://developer.android.com/guide/practices/page-sizes) (checked 2026-12-26). Unity 6 supports it ([Unity on Android](https://developer.android.com/games/engines/unity/unity-on-android)). **Check every native plugin** (ads, Play Games, IAP) in the built app.

**Memory and code size.** From **2027-02-15**, games must stay under Google's memory limits. Games with more than 50 MB of DEX code must also shrink it. [December 2026 updates](https://support.google.com/googleplay/android-developer/answer/19029379) (checked 2026-12-26). Test on a cheap phone.

**Data safety form.** Required for closed, open and production tracks. A privacy policy is required in Play Console and in the app. SDK data counts as our data. [Data safety](https://support.google.com/googleplay/android-developer/answer/10787469), [User Data policy](https://support.google.com/googleplay/android-developer/answer/9888076) (checked 2026-12-26)

| Source | Data to declare | Purpose |
|---|---|---|
| [AdMob](https://developers.google.com/admob/unity/privacy/play-data-disclosure) (collected and shared) | IP address (approximate location), app interactions (launch, taps, video views), diagnostics, device IDs (advertising ID, app set ID) | Ads, analytics, fraud prevention |
| [Play Games](https://developer.android.com/games/pgs/data-collection) | Player identity, achievements and game activity, saved game data and screenshot, diagnostics, analytics | App function, analytics |

- Data is encrypted in transit.
- We must say how users can ask to delete data.
- If we make our own accounts, we must offer account deletion in the app and on the web. We plan none. (Whether Play Games sign-in counts is my reading: it does not. Not verified.)

**Content rating (IARC).** We answer one form and get ratings for each region. [Rating levels](https://support.google.com/googleplay/answer/6209544) (checked 2026-12-26):
- PEGI 7 and the general "7+" allow scenes or sounds that can frighten children.
- PEGI 3 must avoid things likely to scare young children.
- USK 6 allows occasional scary moments.
- **My estimate** for gentle ghosts with no gore or violence: about PEGI 7 / ESRB Everyone or Everyone 10+. This is not promised. The form decides.
- Also answer truthfully about ads and purchases.

**AI-generated content.**
- The [AI-Generated Content policy](https://support.google.com/googleplay/android-developer/answer/14094294) is for apps that **make** content with AI for the user. Our game does not.
- Play Console has a **self-declaration for AI-made store pictures and videos**, where law requires a label. Declared items get an "AI" label. [Help page](https://support.google.com/googleplay/android-developer/answer/17262077) (checked 2026-12-26)
- No rule was found about AI art inside a game. This is not proof that none exists.

**Other items for the owner.**
- A "trader status" declaration in Play Console started November 2026. For a paid or ad-funded app, contact details may be shown publicly in the EU. (The public display is from my general knowledge, not verified.) [October 2026 announcement](https://support.google.com/googleplay/android-developer/answer/18100766) (checked 2026-12-26)
- Data from the **Play Age Signals** API must never be used for ads or analytics. We do not need it unless the law requires it. [Overview](https://developer.android.com/google/play/age-signals/overview) (checked 2026-12-26, seen through search results)

## 7. Daily rewards and rewarded ads for under-13s

- No Families rule was found that bans daily rewards or rewarded ads for children. [Families policy](https://support.google.com/googleplay/android-developer/answer/9893335) (checked 2026-12-26)
- Limits that do apply: certified ad SDK, no personalised ads, ad closeable after **5 seconds**, no emotional pressure, coins clearly different from money.
- So a normal 30-second unskippable rewarded video may not be allowed for children. Test what AdMob shows with the child setting.
- The age guide lists penalties as unsuitable for ages 5 and under, and addictive elements as unsuitable for 16-17. [Target audience page](https://support.google.com/googleplay/android-developer/answer/9867159)
- **For us (advice):** the daily reward should not punish a missed day. No "you will lose your streak" messages.

## 8. Checklist: what the game must do

**Audience and store**
- [ ] Owner decides the age groups. Advice: 13+.
- [ ] Teen or adult art style. No child-focused store pictures or text.
- [ ] Privacy policy link in Play Console and in the game.
- [ ] Data safety form, IARC form, ads declaration.
- [ ] Declare AI-made store assets if required.

**Ads**
- [ ] Rewarded ads only after a clear tap, with the reward shown first.
- [ ] Interstitial only after the results screen. Never on launch, exit, in play, or on the way into a case. Never in the tutorial. At most one between cases.
- [ ] UMP consent at start, and a "Privacy options" button.
- [ ] Set age treatment and max ad rating before the ad SDK starts.
- [ ] Test ids in development. `app-ads.txt` on a website before release.

**Play Games**
- [ ] PGS v2 plugin. Test on Unity 6000.3.
- [ ] Game works fully without sign-in. Local save first.
- [ ] 10+ achievements, 4 in the first hour, unique icons.
- [ ] Cloud save with screenshot, description, play time and conflict handling.

**Billing**
- [ ] Unity IAP 5.4+.
- [ ] Acknowledge "remove ads". Restore it at start. Handle pending purchases.

**Release**
- [ ] Target API 36 or higher.
- [ ] Check 16 KB alignment of all native libraries.
- [ ] Watch memory use.
- [ ] 12+ testers for 14 days, then apply for production.

**Only if under 13 is chosen**
- [ ] Neutral age screen (mixed audience).
- [ ] Child ad settings, rating G, certified ad sources only, no advertising ID.
- [ ] 5-second close rule for all ads.
- [ ] No Play Games for child-only. Optional only for mixed.

## 9. Not verified

- How Google will judge **our** art. No page gives a clear test for "appeals to children".
- The exact IARC rating we will get.
- Play Games Unity plugin on **Unity 6000.3**. No official support statement found. The year of release v2.3.0 is not shown.
- Whether a newer Unity IAP than 5.4.x exists.
- Whether 15% fee tier enrolment is automatic. Which markets already use the new fee structure (the official list page only gave India's group date clearly).
- Any rule on AI art **inside** the game.
- That daily rewards have no special limit for children: nothing was found, but the very long full [Developer Program Policy](https://support.google.com/googleplay/android-developer/answer/18977446) (effective 2026-12-09) was read only in part.
- Whether Play Games sign-in triggers the account deletion rule.
- Indian law (for example the DPDP Act on users under 18) was not checked. It is not a Google rule.
