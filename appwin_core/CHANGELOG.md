## 1.5.1

Native SDKs iOS 1.5.0 and Android 1.5.1, released with the other packages. Nothing changes in this package. No Dart API change.

## 1.5.0

Native SDKs iOS 1.5.0 and Android 1.5.0, released with the other packages. Community and Support labels follow the `language` passed to `identify` / `updateUser` when the SDK ships it (English, French), otherwise the phone's. No Dart API change.

## 1.4.2

Native SDKs iOS 1.4.1 and Android 1.4.1, released with the other packages. Nothing changes in this package. No Dart API change.

## 1.4.1

Native SDKs iOS 1.3.1 and Android 1.3.1, released with the other packages. Nothing changes in this package. No Dart API change.

## 1.4.0

Native SDKs iOS 1.3.0 and Android 1.3.0, released with the other packages. Nothing changes in this package. No Dart API change.

## 1.3.1

Native SDKs iOS 1.2.1 and Android 1.2.1. The session init sends the store account country (App Store storefront; Google Play when the app already ships Play Billing). No Dart API change.

## 1.3.0

Native SDKs iOS 1.2.0 and Android 1.2.0. iOS: no longer depends on CocoaPods trunk, which becomes read-only on 2 December 2026. With Swift Package Manager (Flutter 3.41 or later) the plugin takes `appwin-ios` from GitHub; with CocoaPods it compiles the native iOS sources it ships, inside its own pod. After upgrading, run `pod install`: the `Appwin…` pods leave your `Podfile.lock`. Remove any `pod 'AppwinCore'` (or other `Appwin…` pod) you declared yourself. No Dart API change.

## 1.2.0

Native SDKs iOS 1.2.0 and Android 1.2.0. No API change on this side.

## 1.1.0

Native SDKs iOS 1.1.0 and Android 1.1.0. `AppwinPause` and `AppwinInitResult.pause` are new. While the organisation's Grow subscription is paused, Support and Community still answer `ready` and their screens say « on hold »; the pause (`since`, `title`, `message`) rides on the init result and on the availability stream (`availabilityUpdates`). `isReady` stays true and nothing changes in an existing app. On iOS the pause is refreshed with each verdict: a pause that changes alone is read at the next `initialize()`.

## 1.0.0

Native SDKs iOS 1.0.0 and Android 1.0.0. The public API is stable from now on and follows semantic versioning: no breaking change before 2.0.0; the symbols deprecated during 0.x keep working through 1.x. Builds with Xcode 26.0 (Swift 6.2).

## 0.16.0

Native SDKs iOS 0.16.0 and Android 0.16.0. `AppwinCore.instance.track(name, props)` and `AppwinCore.instance.setConsent(state, purpose: ...)` are new, with `AppwinConsentState` and `AppwinConsentPurpose` (`analytics`, `marketing`, `advertising`, granted by default). Automatic events (`app_install`, `app_update`, `app_open`, `app_background`, `session_start`, `push_opt_in`, `push_opened`...) now start at `configure`, with any product. Two warnings. A journey triggered on `session_start` now starts when the customer comes back after 30 minutes away, not on every process launch. Calling both `AppwinCore.instance.track("purchase")` and the deprecated `AppwinNotifications.trackEvent(purchase)` counts the purchase twice: remove the old call.

## 0.15.0

Native SDKs iOS 0.15.0 and Android 0.15.0 (in-app moderation, see `appwin_community`). No API change on this side.

## 0.14.2

Native SDKs iOS 0.14.2 and Android 0.14.2 (community unread badge fix). No API change on this side.

## 0.14.1

Native SDKs iOS 0.14.1 and Android 0.14.1 (community UI polish). No API change on this side.

## 0.14.0

Native SDKs iOS 0.14.0 and Android 0.14.0 (profile editing on the community view, see `appwin_community`). No API change on this side.

## 0.13.0

Native SDKs iOS 0.13.0 and Android 0.13.0 (community fonts, see `appwin_community`). No API change on this side.

## 0.12.0

Native SDKs iOS 0.12.0 and Android 0.12.0.

- Core: `customAttributes` on the user attributes (snake_case keys, up to 50,
  values up to 200 characters, `null` removes one), usable for push audiences.

## 0.11.2

Native SDKs iOS 0.11.1 and Android 0.11.2: session replay no longer makes the
app stutter (see `appwin_analytics`). No API change on this side.

## 0.11.1

Android SDK 0.11.1: session replay fix in release builds (see `appwin_analytics`).
No API change on this side.

## 0.11.0

Native SDKs 0.11.0: session replay in Analytics (see `appwin_analytics`).
No API change on this side.

## 0.10.0

Native SDKs 0.10.0: crash reporting in Analytics, Community reactions and
in-app banner, `registerPushToken` no longer fails on a transient 5xx/429.
No API change on this side.

## 0.9.2

**Native SDKs 0.9.2.** Support and Community screens aligned on the InApp
mockups: customizable gradient, `colorScheme` and `grayWarmth` from the
dashboard, Help Center title and welcome message, "My inbox" hidden until a
conversation exists. No API change on this side.

## 0.9.1

Native SDKs 0.9.1: `registerPushToken` waits for the session before posting
and retries once with a fresh session after a 401 caused by a concurrent
`identify`. No API change on the Dart side.

## 0.9.0

- `availabilityUpdates(AppwinProduct)`: a product's verdict, then every change
  (a dashboard toggle, a plan that lapses), revalidated when the app returns to
  the foreground. New `AppwinProduct` enum.
- `AppwinInitResult` now compares by value.
- Debug builds of the host app unlock Community without the plan (a native
  SDK change, nothing to call); release builds still need it.

## 0.8.0

- **Breaking:** `identify(externalId, {attributes})`, `updateUser(AppwinUserAttributes)` and `logout()` are the only identity API; `bootstrapSession`, `clearIdentity` and `signOut` are removed. `identify` and `updateUser` throw on failure; `logout` never throws.
- **Fixed:** the external id is persisted across launches and kept by every session renewal.

- `AppwinPush`: `isAppwinPush`, `handleTap`, `handleForeground` and
  `handleMessage`, for an app that owns its push stack (FlutterFire). Wire them
  to `getInitialMessage`, `onMessageOpenedApp`, `onMessage` and the background
  handler, and an Appwin push opens what it points to, a Support reply its
  conversation. Parsing and routing stay native.
- **Fix.** Android: the push tap that cold-starts the app is no longer lost.
  The native SDK reads the launch intent from `configure()` onward, which in
  Flutter runs after the activity resumed; the plugin now hands it over right
  after `configure()`, and every later tap through `onNewIntent`.

## 0.5.1

- iOS via CocoaPods is fixed. The podspec asked for `AppwinCore ~> 0.1`, a range
  an old `Podfile.lock` already satisfied, so `pod install` never upgraded the
  native SDK and the build failed on a symbol the pinned Core did not have. It
  now pins `>= 0.5.1, < 1.0.0`. Native 0.5.1 also restores the CocoaPods build,
  which 0.5.0 broke outright. No Dart API change.

## 0.5.0

- Native SDKs at 0.5.0: analytics with a persisted offline queue, install
  attribution, in-app banners. No change to the Dart API.

## 0.4.1

- Documentation on the whole public API, up from 43%: what Appwin is, what the
  foundation holds versus the products, and every symbol on the platform
  interface and the method channel.
- Real example app. `appwin_core` had none, so its page carried no runnable
  integration: configure, identify plus bootstrap, sign out.

## 0.4.0

- `registerPushToken()` and `hasRegisteredPushToken()` on the foundation.
  Strongly recommended with Support and Community; required with Notifications.
- Products log a debug warning on `initialize()` when the token is still missing.

## 0.3.0

* New sibling package `appwin_notifications`: push tokens, automation events
  and in-app messages. The product existed natively and in React Native but
  had no Flutter package.

## 0.2.1

* Real example app: configure, initialise, then render from the answer. It was
  still the Flutter template, which called neither.
* Package page: simpler snippets that print the result instead of wiring state,
  and a clearer note on installing `appwin_core` (you do not).

## 0.2.0

Exposes `AppwinInitResult`, the answer returned by each product's
`initialize()`. `configure()` itself is unchanged.

## 0.1.1

* Package page rewritten for pub.dev: what Appwin is, what this package does,
  installation, a minimal start, and links to the guide for the rest.
* Real licence file instead of the Flutter template placeholder.

## 0.1.0

* First published release. Bridges the native iOS and Android SDKs.

## 0.0.1

* Initial version: a single `configure` for every product, session
  (`bootstrapSession`), identity (`identify`, `clearIdentity`, `signOut`),
  `deviceId`. iOS and Android.
