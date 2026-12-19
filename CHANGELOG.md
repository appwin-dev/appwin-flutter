# Changelog - Appwin SDK for Flutter

Versions follow [semantic versioning](https://semver.org).

Each Appwin artefact versions independently: a fix here does not move the iOS,
Android or React Native SDK. All four numbers live in one place, `version.json`
in the monorepo, and the release script derives every manifest and every
cross-artefact pin from it.

The six packages (`appwin_core`, `appwin_support`, `appwin_community`,
`appwin_notifications`, `appwin_analytics`, `appwin_attribution`) are
released together and share **this** version. They pin the native iOS SDK at the
version they were tested against, which moves on its own schedule.

## 1.5.1

**Native SDKs iOS 1.5.0 and Android 1.5.1.**

- Android: an image added to a Community post or comment is sent with its width and height, as on iOS, so the feed shows it at its real shape instead of cropping it to 4:3. No Dart API change.

## 1.5.0

**Native SDKs iOS 1.5.0 and Android 1.5.0.**

- Community and Support labels follow the `language` passed to `identify` / `updateUser` when the SDK ships it (English, French), otherwise the phone's. No Dart API change.
- Android: Flutter 1.4.1 and 1.4.2 pinned Android 1.3.1 and 1.4.1, which never reached Maven Central. 1.5.0 pins a published Android SDK again: remove any `io.appwin` version forcing from your Android build.

## 1.4.2

**Native SDKs iOS 1.4.1 and Android 1.4.1.**

- Community: a video picked in the composer is compressed before upload (H.264, 720p, 30 fps, about 25 MB a minute), so a 4K camera video no longer hits the 75 MB limit. No Dart API change.
- The native A/B test client of iOS and Android 1.4.0 comes along; it has no Dart API yet.

## 1.4.1

**Native SDKs iOS 1.3.1 and Android 1.3.1.**

- Community: the feed shows one comment under each post, the most liked or else the latest: like it in place, or tap it (or « Reply ») to open the post. Links in posts and comments are styled and open on tap. No Dart API change.

## 1.4.0

**Native SDKs iOS 1.3.0 and Android 1.3.0. Community: post from your own screen.**

- `AppwinCommunity.instance.createPost(text:, images:, groupId:)` publishes a post as the current member from a screen your app draws, without opening the feed. Text is required; up to 10 images (`Uint8List`). Returns an `AppwinCommunityCreatedPost` (`id`, `status`), or `null` when the post could not be created, like every Appwin call in Flutter.

## 1.3.1

**Native SDKs iOS 1.2.1 and Android 1.2.1.**

- « See more » works in the community moderation queue on iOS, and the Notifications inbox keeps its place after opening a post (iOS and Android). Nothing to do on the Dart side.
- The session init sends the store account country (App Store storefront; Google Play when the app ships Play Billing). Nothing to do on the Dart side.

## 1.3.0

**Native SDKs iOS 1.2.0 and Android 1.2.0.** iOS without CocoaPods trunk, which becomes read-only on 2 December 2026.

- With Swift Package Manager (Flutter 3.41 or later, deployment target 16.0 in Xcode), each plugin takes `appwin-ios` from GitHub, the package a native iOS app adds.
- With CocoaPods, each plugin compiles the native iOS sources it ships, inside its own pod: nothing is fetched from trunk any more. After upgrading, run `pod install`; the `Appwin…` pods leave your `Podfile.lock`. Remove any `pod 'AppwinCore'` (or other `Appwin…` pod) you declared yourself: the two copies would collide.
- Under CocoaPods the native module carries the plugin's name: host Swift code that imports one writes `import appwin_notifications`, not `import AppwinNotifications`.
- No Dart API change.

## 1.2.0

**Native SDKs iOS 1.2.0 and Android 1.2.0.** Community: the bell opens an inbox.

- `appwin_community`: the bell opens Notifications, with the sanctions to acknowledge at the top and the activity on the member's posts and comments (comments, replies, likes and votes, grouped), paginated. A tap opens the post or the reply thread. The badge clears in the inbox, no longer when the feed opens.
- iOS: feed photos no longer stay grey after a scroll. Android: a post counts a view each time it appears on screen.
- The « on hold » screen reads « Back soon » / « On revient vite » when the API serves no text.
- No Dart API change.

## 1.0.0

**Native SDKs iOS 1.0.0 and Android 1.0.0.** **Stable release.** The public API is stable from now on and follows semantic versioning: no breaking change before 2.0.0. The symbols deprecated during 0.x keep compiling and working through 1.x.

- Builds with Xcode 26.0 (Swift 6.2): the image viewers of Support and Community no longer fail with `ambiguous use of operator '/'` (the drag fade mixed `CGFloat` and `Double`; Xcode 16 and recent Xcode 26 releases picked one silently).
- Community: a post's detail refreshes in place, without going back to the feed, and the bell updates after a moderation action.
- Community: the comment bar stays above the keyboard when the SDK runs inside a Flutter app, and a post and its comments refresh without going back to the feed.

## 0.16.0

**Native SDKs iOS 0.16.0 and Android 0.16.0.** `AppwinCore.track` and consent per purpose.

- `AppwinCore.instance.track('purchase', {'value': 9.99})` is the one way to describe what happened: it reaches Analytics, journeys and the ad networks, according to consent. The Analytics and Notifications methods still work, deprecated, and go through the same native stream, so both paths end in the same batches.
- `AppwinCore.instance.setConsent(AppwinConsentState.denied, purpose: AppwinConsentPurpose.marketing)`: three purposes, `analytics`, `marketing` and `advertising`, granted by default. Without a purpose it sets the three; `unknown` keeps events on the device until the answer; if no purpose is granted nothing is sent and the local queue is emptied.
- `AppwinConsentState` replaces `AppwinAnalyticsConsent`, which stays as a deprecated `typedef`. A consent refused in 0.15.0 stays refused on the three purposes.
- `advertising` is a purpose of the event stream only. It is separate from `AppwinAttribution.setAdvertisingConsent`, which stays the only switch for the IDFA / GAID and the ad networks (unchanged).
- A refusal through `AppwinCore.setConsent` also purges the recorded session replay.
- Automatic events, sent by Core without the studio: `app_install`, `app_update`, `app_open`, `app_background`, `session_start` / `session_end`, `screen_view`, `install_referrer` (Android, once), `push_opt_in` and `push_opened`. `app_open`, `app_background`, `push_opt_in` and `push_opened` are reserved names: `track` ignores them with a log.
- `configure` starts the event pipeline and the lifecycle whichever products are installed: an app with only Notifications or Support now gets sessions and automatic events. There is one lifecycle observer, in Core.
- An app that had none of the old install flags (Notifications or Support only, upgraded) and whose device was already known emits `app_update`, not `app_install`. An app that already had Analytics or Attribution emits no `app_install` again.
- `push_opt_in` is now sent once per install, on iOS and Android. A device that was already opted in before the upgrade does not re-send it: journeys on `push_opt_in` won't fire for existing users. A grant through the studio's own permission prompt on an already-known device is not counted. Likewise, on a device upgraded from an earlier version, a grant seen by the Flutter plugin is not counted: the flag is set silently so existing users don't fire journeys.
- Notifications no longer sends `session_start` nor observes the lifecycle. `trackEvent` with `appOpen`, `appBackground`, `sessionStart` or `pushOptIn` now sends nothing.

**Two things to tell your studios**

- A journey triggered on `session_start` now starts when the customer comes back after 30 minutes away, not on every process launch. Notifications no longer sends its own `session_start` at `start()`: sessions are real ones (30 minutes of inactivity or 24 hours of age), owned by Core.
- A custom `eventName` that does not match `^[a-z][a-z0-9_]{0,63}$` (for example `OnboardingFinished` or `level-complete`) is no longer sent by `trackEvent`: it is dropped, with a log in debug builds only. Rename the event, and the trigger of the journey that listens to it, to a `snake_case` name. Properties are now limited to 20 keys, and string values are cut at 256 characters.
- Calling both `AppwinCore.track("purchase")` and the deprecated `AppwinNotifications.trackEvent(.purchase)` counts the purchase twice: remove the old call. The SDK does not de-duplicate, each call is one event.

## 0.15.0

**Native SDKs iOS 0.15.0 and Android 0.15.0.** In-app moderation, no public API change.

- The moderation screen has two tabs, as on the dashboard: « To review » and
  « Reviewed ». Handled content stays findable with who decided and when, and
  the decision can still be changed (make public again, delete, hide).
- A moderator can reply to the author of a queued content. The reply is a
  comment under the post: the author reads it even when the post stays hidden
  from the rest of the community.
- On a member's profile, moderators and admins see the member's email and app
  user id, each with a copy button. The API sends them to no one else.

## 0.14.2

**Native SDKs iOS 0.14.2 and Android 0.14.2.** Community fix, no API change.

- The unread notification badge now clears. Opening the Community feed, or
  coming back to it (for example from a host tab), marks all of the member's
  notifications as read and the unread count drops to 0. Before, nothing marked
  them read, so a badge that appeared never went away.

## 0.14.1

**Native SDKs iOS 0.14.1 and Android 0.14.1.** Community UI polish, no API change.

- Poll creation redesigned to the Figma spec: bordered option fields, a dashed
  "add an option" row, the post text below the options, and the placeholder in
  the right grey. The option field no longer shifts height when focused.
- Poll result bars animate in; a chosen reaction shows its emoji in place of
  the heart; videos keep their sound regardless of the silent switch; a forced
  light or dark theme is now fully applied.
- A rate-limit banner appears when posting or commenting too fast (HTTP 429).
- iOS: post, reply thread, moderation, sanctions and profile use the native
  navigation bar; the profile and notifications no longer nudge the back button
  when their content loads.
- Android: the publish button no longer flickers on the first typed character;
  opening a group shows a single centred loader; the composer and profile
  editor open as bottom sheets; text is no longer letter-spaced.
- Both: heart and comment icons refreshed from Figma; the feed accent glow is
  lighter.

## 0.14.0

**Native SDKs iOS 0.14.0 and Android 0.14.0.** Profile fields managed by the app, declared on the view.

- **Breaking:** `AppwinCommunity.instance.onEditProfile` is removed. The
  profile editing handlers now go on the view that shows the feed:
  `AppwinCommunityView(onEditProfile:, onEditProfilePhoto:, onEditProfileName:)`,
  and the same parameters on `AppwinCommunity.instance.presentCommunity()`.
- Community, profile fields managed by the app: with `onEditProfilePhoto`,
  tapping the photo in the SDK's profile editor calls your app instead of
  opening the photo library; with `onEditProfileName`, the name is read-only
  in the SDK, tapping it calls your app, and the anonymity switch is hidden.
  The bio stays editable in the SDK. `onEditProfile` still replaces the whole
  editor.
- The SDK closes its own screens (profile sheet, editor, the feed opened with
  `presentCommunity`) before calling your handler, so your route shows on top.
  A post opened from a notification, with no view mounted, hides the fields
  your app owns instead of letting the member edit them in the SDK.
- Community, iOS: the profile opens at full width right away, and after
  posting the feed returns to its real top (or brings the new post into view
  when pinned posts sit above it).

## 0.13.0

**Native SDKs iOS 0.13.0 and Android 0.13.0.** Separate title and text fonts in Community; custom fonts on Android and in Flutter apps.

- Community, fonts: the studio sets a font for titles (the feed title and the
  member's name on their profile) separately from the font for texts. The
  title font follows the text font until the studio chooses one.
- Community, custom fonts work on Android: the name the studio gives is
  looked up in `res/font/` (Android resource naming, `Caprasimo-Regular` →
  `caprasimo_regular.ttf`) and in `assets/fonts/`. Until now Android used the
  system font whatever the studio set.
- Community, custom fonts in a Flutter app: a font declared in `pubspec.yaml`
  is found with no native setup, on iOS and Android, by PostScript name, file
  name or family name. Adding the file to the Runner target and `UIAppFonts`
  is no longer needed.
- Community, a custom font the SDK cannot find is reported once in the debug
  console (Xcode, Logcat under `Appwin`) instead of falling back silently.
- No breaking change in the Dart API: update and rebuild.

## 0.12.0

**Native SDKs iOS 0.12.0 and Android 0.12.0.** Community moderation in the app, emoji reactions, sanctions; custom user attributes.

- Community, in-app moderation: moderators and admins get a flag with the
  pending count and a Moderation screen to restore, confirm, keep or hide
  reported content. From any post, comment or profile they can hide or delete
  with a reason, move a post to another group, pin it (end date and/or views
  per member), warn, shadow-ban or ban a member.
- Community, members: a new report sheet; a bell lists the sanctions they
  received (removed post or comment, warning, ban) until they tap "Got it";
  a post or comment removed by moderation as it is published shows an alert
  instead of disappearing.
- Community, reactions: 11 emojis on a long press of a post's heart or a
  comment, when the studio enables emoji reactions; the post comes forward and
  the rest of the screen dims. Heart-only communities keep the single heart.
- Community, design: admin badge on avatars, redesigned profile editing and
  anonymous banner in the composer, « ⋯ » menus that open on the dots. The
  studio's permissions for images, videos, polls and comments are applied.
- Core: `customAttributes` on the user attributes (snake_case keys, up to 50,
  values up to 200 characters, `null` removes one), usable for push audiences.
- Notifications, iOS: push taps are tracked when FlutterFire owns the
  notification delegate, and a push received in the foreground shows the
  in-app banner.
- No breaking change in the Dart API: update and rebuild.

## 0.11.2

**Native SDKs iOS 0.11.1 and Android 0.11.2.** Session replay no longer makes
the app stutter.

- iOS: Flutter renders the replay frames itself, on the engine's threads. The
  main thread is no longer held while the engine renders the screen a second
  time (about 150 ms every second on an iPhone 15). Same quality, two pixels
  per point, and the masks come from the same frame. Scrolls and animations
  are recorded.
- Android: a Flutter screen is recorded while it scrolls or animates: its
  capture costs the app's threads under 1 ms.
- A screen showing a native view (a platform view, a native screen over
  Flutter) keeps the native capture, which now waits for the screen to be
  still: no capture while a finger is down or a scroll or an animation runs,
  and at least one frame every 10 s.
- No API change: update and rebuild.

## 0.11.1

**Android SDK 0.11.1.** Session replay on Android recorded black frames in
release builds: R8 renamed Flutter's surface view, so it was never captured.
The Android SDK now keeps that class name in minified apps. Rebuild your
release to get it; nothing to change in your code.

## 0.11.0

**Native SDKs 0.11.0.** Session replay in Analytics (ADR-0057):

- The screen is recorded as a video (H.264, one frame per second, segments of
  10 s) and masked on the device before encoding: nothing masked ever leaves
  the phone. Off by default: switch it on per app on the Session replay page.
- Text fields are always masked, web views too unless you unmask them. Other
  text and images follow the project settings, shown by default.
- `AppwinMask` and `AppwinUnmask` widgets to mask or show a part of the screen.
- `AppwinNavigatorObserver`: add it to `navigatorObservers` and named routes
  become screens, on the analytics funnels and the replay timeline.
- `initialize(sessionReplay: false)` never records this app, whatever the
  dashboard says.
- Android: recording now works in a Flutter app from the first screen (it
  waited for the next resume), and Flutter's surface is captured (it came out
  black).

## 0.10.0

**Native SDKs 0.10.0.** Crash reporting in Analytics (ADR-0056):

- `AppwinAnalytics.instance.initialize()` gains `crashReporting` (default
  `true`) and `inAppPackages`. Uncaught Dart errors are reported as non-fatal,
  previous handlers (Crashlytics, Sentry) still run.
- `AppwinAnalytics.instance.recordError(error, [stack, fatal])` for errors your
  code catches.
- Native crashes and ANRs are captured by the native SDKs.

Also from the native SDKs: Community reactions and in-app banner, no more gap
under the Community button when embedded in a Flutter screen, and
`registerPushToken` no longer fails on a transient 5xx/429.

## 0.9.2

**Native SDKs 0.9.2.** Support and Community screens aligned on the InApp
mockups: customizable gradient, `colorScheme` and `grayWarmth` from the
dashboard, Help Center title and welcome message, "My inbox" hidden until a
conversation exists. No API change on this side.

## 0.9.1

**Native SDKs 0.9.1.** `registerPushToken` now waits for the session before
posting and retries once with a fresh session when the bearer was rotated
meanwhile by a concurrent `identify`: the 401 a token registered right after
`configure` could get is gone. No API change on this side.

## 0.9.0

**Community: events, live counts and your own UI.** `AppwinCommunity` gains
`events` (the current member's own actions, for gamification),
`unreadNotificationCountStream`, `onNotificationTap` / `openPost`,
`onEditProfile` and a live `lastResult`. `AppwinCommunityView(unavailableBuilder:)`
takes your UI while Community is not ready; without it a "coming soon"
placeholder replaces the empty view, with a diagnosis card in debug builds.

**Debug builds unlock Community without the plan.** Release builds still need
it.

**Core.** `availabilityUpdates(AppwinProduct)` streams a product's verdict and
every change; `AppwinInitResult` compares by value.

**Fixed: Swift Package Manager resolution of `appwin_analytics` and
`appwin_attribution`.** Both declared the `appwin-support` product. CocoaPods
was not affected.

Details in each package's changelog.

## 0.8.0

**Breaking: user identity now lives in Core, once.** `AppwinCore.identify`
opens the server session with the id and persists it across launches,
`AppwinCore.updateUser` sets the user attributes (email, name, avatarUrl,
language, timezone, location, plan), `AppwinCore.logout` revokes the session
and starts a fresh anonymous one. Products no longer have identity functions:
they read the session Core holds, and refresh when it changes.

| 0.7 | 0.8 |
|---|---|
| `AppwinCore.instance.identify(externalId: ...)` | `AppwinCore.instance.identify(externalId, attributes: ...)` |
| `AppwinSupport.instance.loginIdentifiedUser(...)` | `AppwinCore.instance.identify(...)` |
| `AppwinSupport.instance.updateUser(...)` | `AppwinCore.instance.updateUser(AppwinUserAttributes(...))` |
| `AppwinSupport.instance.loginUnidentifiedUser()` | nothing: Core opens the anonymous session itself |
| `AppwinCommunity.instance.login(...)` | `AppwinCore.instance.identify(...)` |
| `signOut()`, `clearIdentity()`, `AppwinCommunity.instance.logout()` | `AppwinCore.instance.logout()` |
| `bootstrapSession()` | nothing: internal now |
| `AppwinNotifications.instance.registerPushToken(...)` | `AppwinCore.instance.registerPushToken(...)` |

`AppwinSupportUserAttributes` becomes `AppwinUserAttributes`, in Core.

**Fixed: identifying through Support did not identify.** The id never reached
the server once a session existed, so the visitor stayed an anonymous lead.
Internal session renewals (availability, analytics re-auth) also dropped the
id, and a concurrent `identify` could be handed the anonymous session being
opened. The id is now persisted and reused by every renewal.

**Fixed: a logout kept the device attached to the user.** The next anonymous
session landed on the person who had just signed out (server-side fix, no
action needed).

**`identify` and `updateUser` now throw.** Unlike the rest of the facade,
they surface failures (`ArgumentError` on a blank id, `PlatformException`
otherwise): a sign-in that fails silently leaves the app believing its user
is identified. `logout` never throws.

**Push routing reaches Flutter.** A tap on an Appwin push opens the right
screen - a Support reply its conversation - whether the app was in the
foreground, in the background or cold-started by the tap, and whoever owns the
push stack.

- `appwin_core`: `AppwinPush` (`isAppwinPush`, `handleTap`, `handleForeground`,
  `handleMessage`) for apps on FlutterFire, which forward its callbacks. Android
  no longer loses the tap that launched the app.
- `appwin_notifications`: `start(installsNotificationDelegate:)` to leave the
  iOS notification delegate to the host.
- `appwin_support`: `presentConversation(conversationId)`.

## 0.6.0

**Analytics and Attribution reach Flutter.** Two new packages complete the
product line:

- `appwin_analytics` - `initialize`, `track` (with the `{value, currency}`
  purchase convention), `screen`, `flush`, `setConsent`.
- `appwin_attribution` - `initialize`, `setAdvertisingConsent`,
  `requestTrackingAuthorization` (ATT on iOS, resolves `true` on Android),
  `setAdSignalsDebugMode` (TikTok test events).

Both are thin bridges over the native 0.6.x SDKs, share `appwin_core`'s
single `configure()`, and follow the same availability contract as the other
packages (server verdict, disk-cached, offline-safe).

## 0.5.3

**Native SDKs 0.6.2 under the hood.** Same content as 0.5.2 - which never
reached pub.dev (the publish workflow hung on authentication) - plus natives
that report their real version to the dashboard. No Dart API change.

## 0.5.2

**Native SDKs 0.6.1 under the hood.** The pinned iOS and Android cores gain a
one-hour revalidation TTL on the availability verdict: release builds skip the
network round trip at most launches, debug builds still revalidate every time
so the toggle-relaunch-ready loop stays instant. No Dart API change.

## 0.5.1

**iOS builds through CocoaPods again.** Two things broke it, and both are
fixed here.

The plugins' podspecs asked for `AppwinCore ~> 0.1`, unchanged since 0.1.0.
That range accepts anything below 1.0.0, so an existing `Podfile.lock` already
satisfied it and `pod install` never upgraded the native SDK: apps compiled
0.5.0 Dart glue against a native Core still at 0.2.0 and failed with
`Type 'AppwinCore' has no member 'registerPushToken'`, an error naming the glue
file rather than the version skew. The podspecs now pin
`>= <native version>, < 1.0.0`, the exact CocoaPods spelling of the `from:` in
`Package.swift`, and the release script stamps them from `version.json` like
every other cross-artefact pin.

The native pods themselves were also missing from CocoaPods trunk for 0.3.0,
0.4.0 and 0.5.0, and native 0.5.0 could not compile under CocoaPods at all.
Both are fixed in iOS 0.5.1, which this release pins.

No Dart API change.

## 0.5.0

`updateUser` takes a `plan`, so a studio can segment its customers by
subscription tier without stuffing it into another field.

**Push taps are tracked on iOS.** The plugin now registers itself as an
application delegate and re-asserts the notification delegate on launch and on
every foreground. Firebase Messaging claims that delegate for itself, and
whichever library registered last won: a tap on an Appwin push was attributed
to nothing at all whenever Firebase came second. Re-asserting on both hooks
makes the order irrelevant.

`loginUnidentifiedUser` no longer invents a display name for the anonymous
visitor it creates on Android. It sent `Visitor anonyme <deviceId>` - a French
literal, and a name that then showed in the dashboard as though the customer
had chosen it. The record is created from the device session, with no name.

This release also carries the native SDKs at 0.5.0: analytics, install
attribution and in-app banners. See their changelogs.

## 0.4.0

**Breaking.** `registerPushToken` moved from Support to the foundation: it is
now `AppwinCore.instance.registerPushToken(...)`. The token is shared by Support, Community and Notifications, so it
belongs to the socle rather than to one product; it still posts to the Support
route, so registering it needs no Notifications entitlement. A product whose
`initialize()` runs without a registered token logs a warning - recommended for
Support and Community, required for Notifications - rather than refusing to
start.

`initialize()` answered `AppwinInitStatus.unknown` on a first launch of an app
that was online, and the messenger stayed closed until the next one. The cause
was native, in both foundations: `configure` returns before the bearer exists,
`/sdk/v1/availability` is bearer-only, and the call went out without a token.

This release pins the iOS and Android SDKs at 0.2.1, which await the session
before asking. No Dart API changed.

## 0.2.0

**Breaking.** `AppwinSupport.instance.initialize({appId})` and its Community
equivalent no longer configure the foundation. They take no argument and answer
whether the product may open:

```dart
await AppwinCore.instance.configure(appId: 'your-app-id');
final support = await AppwinSupport.instance.initialize();
if (support.isReady) { ... }
```

Call `AppwinCore.instance.configure()` first, as the guide already showed.

## 0.1.0

First release.
