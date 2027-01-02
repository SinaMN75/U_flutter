## Unreleased

* Plans are sold the way the panel says: `UFullVersion` with `UFullVersionPrices` and `UFullVersionButton` is the whole price page of an app with
  a full version: every period that is sold now, the running promotion with its old price and end, a discount code, and paying.
  `USubscriptions.periodName` names a period. `USubscriptionPlanResponse.offers` replaces `discounts` and `UPlanDiscount`; promotions and codes have their own
  `readDiscounts`, `createDiscount`, `updateDiscount`, and `deleteDiscount`. Needs the matching SinaMN75U.
* Buying in Bazaar: in the `bazaar` edition `USubscriptions.buy` opens the payment of Bazaar, the server checks the purchase, and
  `USubscriptions.restore` gives back what the person already owns. `UStoreBilling.prices` are the prices Bazaar shows. An app needs
  `android/app/src/bazaar/AndroidManifest.xml`; without it nothing changes. Needs the matching SinaMN75U.
* `u:app build web --ftp <address> --ftp-user <name> --ftp-password <password>` also publishes the web build to a site over FTP.
* The start pages the side apps share: `USplash` (logo, name, tagline, the arc that draws itself and the maker's sign), `UOnboarding`
  (pages with a picture, dots, skip, next and previous; beside each other on wide screens), `UMakerSign` and `UMakerArc`.
* `UBrandTheme` builds a whole theme from a few colors, corners and fonts. `UDrawing` writes translated words on an SVG picture, and
  `UDrawingText` is a word whose size belongs to a picture.
* `ULook.still` is true when nothing should move, also for Reduce Motion of iOS and macOS. `UApp.firstLocale` is the device's language
  if the app has it.
* **Breaking, needs the matching SinaMN75U.** Every data enum starts with `Tag`, and each entity has one enum
  for all its states, in groups of a hundred. The order of `tags` and the numbers mean nothing: check
  with `contains`, and with the named lists of each enum, like `TagListing.statuses` and `TagProperty.features`.
  `values.group(500)` is gone; use the list, like `TagHotel.amenities`.
  * Only renamed: `CurrencyCode` is `TagCurrency`, `CountryCode` is `TagCountry`, `LanguageCode` is
    `TagLanguage`, `ServiceCategory` is `TagServiceCategory`, `MaterialKind` is `TagMaterial`, `Usc` is `TagUsc`,
    and in the same way `TagAreaUnit`, `TagDistanceUnit`, `TagAutomotiveService`, and `TagRsvpAnswer`.
  * Moved into the enum of their entity, with new names and numbers: `ListingTransaction.sale` is
    `TagListing.sale` (701), `PropertyFeature.parking` is `TagProperty.parking` (602), `DealLineKind.nights` is
    `TagDeal.lineNights` (901), and so on. The whole table is in the backend docs, on the changes page.
  * Send `transaction`, `availability`, and `included` of a listing, `features`, `landUse`, and `orientations`
    of a property, `features` of a vehicle, and `field` of a job in the `tags` of the same params. The responses
    keep getters of those names. `URepairParams` is gone; its values are tags of the conversation.
  * `UOrganizationSubscription` has `tags`; `status` and `paidVia` are `TagSubscription`, no longer numbers.
  * `TagHousekeeping` and `TagGender` are gone; use `TagListingUnit.conditions` and `TagUser.male`.
* **Breaking, needs the matching SinaMN75U.** `UServices.category.reorder` and `UCategoryReorderParams` are gone; send the new
  `order` with `UCategoryUpdateParams`.
* **Breaking, needs the matching SinaMN75U.** Fewer routes, so fewer methods; nothing that worked is gone:
  * `follow.follow`, `followReturningId`, `unfollow`, `setNotify`, and `readMine` are `follow.create`, `delete`, `update`, and `read`.
  * `wallet.readByUserId` is `wallet.read` with `userId`; `notification.markAllRead` is `notification.update` with `allRead`.
  * `organization.setOrganizationMember`, `removeOrganizationMember`, and `clockShift` are `updateOrganization` with `member` or
    `removeMemberId`, and `updateShift` with `clock`.
  * `store.review`, `terminal.approve`, and `terminal.reject` are `update` with `status`.
  * `readById` of users, stores, and products stays; it uses `Read` now. The unused ones of blogs and merchants are gone.
* 772 texts that no app used are gone from the ARB files, and `UServices.property`, whose routes the server no longer has.
* Fix: `ULive` keeps one connection and one waiting retry. Before, a dropped connection could start several
  retries that doubled each time, and on web the wait grew until it threw `Unsupported operation: Infinity`.
* Fix: map tiles show on web when the browser storage is full or blocked; only the cache is skipped.
* Fix: `UText*` with `selectable: true` and `maxLines` keep the height of their text.
* `UNumberInputFormatter(allowPlus: true)` lets a phone number start with «+». Off by default.
* `UFormat` (money, numbers, distance, time, dates, percent, `ltr`, `device`), `ULook`, and `UUploads`
  (upload several files, open private ones) for every app.
* `UVoice.speak(text, language: "el-GR")`: reads a text aloud with the voices of the system on Android, iOS,
  macOS, and web; false when there is no voice for the language. No new dependency.
* `UAuth.sessionId`: the current session, to tell this device from the others in the list of sessions.
* `UListingFilter.period`, `automotive` in the store and product searches, `UAppSettingsResponse.deal`,
  and `UDealSummaryParams.startedInside`. Optional; without them nothing changes.
* The live event `deal` comes with a `dealId` when a deal of the user changed.
* Labels in the four languages also for `CurrencyCode`, `IdentityDocumentKind`, `TagJobApplication`, and
  `TagReport`; `CountryCode.isoCode`.
* **Vehicle market (SinaMN75U `Automotive`).** `UServices.vehicle`: garage `update`, records, inspection
  reports, and accident reports; `UServices.listing`: `createAuction`, `readAuctions`, `updateAuction`;
  `UServices.wallet`: `setMember`, `readMembers`, `deleteMember`. New fields for vehicle listings, lease
  terms, extras, driving and ride rules, rentals, help on the road, orders and returns, disputes, swaps,
  driving licence, places, country driving guides, and calls. Send `automotive: true` to read this
  market; without it nothing changes for other apps. `UVehicleCreateParams.licencePlate` and
  `URegionUpdateParams.title` are now optional, `UServices.notification.markAllRead` takes an optional `p`.
  Every enum of this market has a `label` in the four languages (`TagVehicle.suv.label`,
  `VehicleFeature.sunroof.label`, `ServiceWork.oilChange.label`, `TagDealStep.fine.label`, and 20 more
  in `u_enum_labels.dart`), also for `TagDeal`, `TagDealStep`, `TagOrganization`, `TagPlanLimit`,
  `DealLineKind`, and `BookingPeriod`.
* Fix: `toMap()` of blog, terminal, dorm, and hotel responses no longer throws when they hold a list.
* Fix: buying a personal plan no longer fails on the missing `organizationId` of `USubscriptionBuyResponse`.
* **`USharedSignIn`: "continue as …" between separately installed apps of one publisher.** Each app
  keeps a record (user, masked contact, app name, sign-in key) that only its sibling apps can read:
  a signature-protected `USharedSignInProvider` on Android (declared by the app), a shared keychain
  access group on iOS and macOS, a cookie on the shared parent domain on web. `configure`,
  `accounts`, `write`, `clear`; with SinaMN75U, `publish` and `signIn` use the new
  `UServices.auth.createSignInTransfer` / `redeemSignInTransfer`. `UWebBridge.cookies()` and
  `setCookie()` on web.
* Geo: `UServices.geo.createVisit`, `readVisits`, `deleteVisit` (`UPlaceVisitResponse`); country and
  city `progress` (`UGeoProgress`) and `utcOffsetMinutes`, country `placeCount` and `entryKit`, place
  `visited`; `TagCountry` entry kit items (3xx), `TagPlaceVisit`; `UUserJson.entryKitDone` and
  `UUserUpdateParams.entryKitDone`.
* Custody: `UCustodyProgramReadParams` `query`, `verified`, `sort`, `latitude`, `longitude`; program
  `distanceKm` and `isMember`. `TagSearchSort.mostMembers`.
* `DateTime.toHijri()` and `toHijriDate()`: tabular Islamic (Hijri) calendar date.
* `UServices.auth.getEmailVerificationCodeForLogin` and `verifyEmailCodeForLogin`: sign in or sign up with a one-time code sent by email.
* `TagUser`: travel usage (9xx), interests (10xx) and `keepOriginalLanguage` (1101).
* `UTextFieldPhoneNumber(countryPicker: false)` keeps the starting country fixed (no picker), for apps
  that accept only one country's numbers.
* **`dart run u:app icon`, `splash` and `build`: no more `flutter_launcher_icons` or `flutter_native_splash`.**
  * `icon <image.png>` writes every icon of all 6 platforms from one PNG: Android legacy, adaptive
    (`--background`, `--foreground`, `--inset`) and Android 13+ themed (`--monochrome`) icons, the iOS
    set without alpha (`--ios-background`), macOS, the Windows `.ico`, a Linux window icon and web
    favicon + maskable icons.
  * `splash` sets the native launch screen on Android up to 11, Android 12+, iOS and web: color,
    logo (`--size`), background image, branding, Android 12+ icon and icon background, dark variants
    of each and `--fullscreen`. `splash remove` restores Flutter's default.
  * `build <apk|aab|ios|ipa|macos|windows|linux|web|all>...` replaces the shell one-liners: it cleans,
    builds and copies `<name>-<version>` files to the Desktop on Windows, macOS and Linux (`--out`,
    `--no-clean`, `--web`, `--args`). Web gives four zips by default: JavaScript and WebAssembly
    (`--wasm`), each with the renderer from the CDN and bundled; `--web js|wasm-all|cdn,wasm,…` picks them. A failed target doesn't stop the others; the summary lists
    the failures with the command to rebuild them (`--fail-fast` stops at the first one).
  * Pure Dart PNG decoder/encoder, resizer, `.ico` and zip writers, so nothing else is installed.
  * New `COMMANDS.md` documents every u:app and official Flutter command with all combinations.

* **`UBle`: Bluetooth Low Energy central on all 6 platforms**, with no plugin dependency: `scan`
  (service and manufacturer-data filters), `connect`, `subscribe` (notifications) and `write`.
  BluetoothLeScanner/BluetoothGatt on Android, CoreBluetooth on iOS and macOS, WinRT on Windows,
  BlueZ over D-Bus on Linux and Web Bluetooth on web (the browser's chooser, from a tap).
  Declare it with `dart run u:app permission add bluetooth`.

* **`UPosLink`: encrypted Bluetooth link to a payment terminal** that sends PC-POS JSON commands
  (`sale`, `balance`, `confirm`, `cancel`, `voidSale`, `refund`, `deviceInfo`, or any `send`).
  Pair once by scanning the terminal's QR code; the link then finds the terminal by itself.
  HMAC handshake and AES-256-GCM per message; the pairing key rotates on first use.

* `UEncryption.aesGcmEncryptBytes`, `aesGcmDecryptBytes` and `constantTimeEqualsBytes` for binary protocols.

* **Native file picker, no `file_picker` dependency.** `UFile.pickFiles`, `pickFile`, `pickImage`
  and `pickVideo` now use the `u/files` channel on all 6 platforms: the Android Photo Picker (API 33+,
  no permission) or the Storage Access Framework, `PHPicker` / the document picker on iOS, `NSOpenPanel`
  on macOS, the GTK native chooser (portal-aware) on Linux, `IFileOpenDialog` on Windows and a file
  input on web.
  * New: `maxCount`, `dialogTitle`, `initialDirectory`, `UFile.pickDirectory()` and `UFileData.path`
    (the real path on desktop, a cached copy on Android/iOS).
  * **Breaking:** `FileType` is now `UFileType` (same values), and `file_picker` is no longer re-exported.

* **`UNfc`, `UNfcCard`, `UNfcReader` (Android).** NFC in both directions, with no plugin dependency.
  * `UNfcCard` emulates a contactless card (HCE). AIDs are registered at runtime, so the bundled
    `UNfcHceService` does nothing until an app calls `start`. It can answer natively, answer from
    Dart through `onCommand`, or keep answering after the app closes with `persist`.
  * `UNfcReader` uses reader mode: `readAid`, `readNdef`, `writeNdef`, `readOnce`, and per-tag
    `send`, `selectAid` and `transceive` (IsoDep, NfcA, NfcB, NfcF, NfcV).
  * `dart run u:app permission add nfc` now also declares `android.hardware.nfc.hce`.

* **New `dart run u:app spm`** moves iOS and macOS from CocoaPods to Swift Package Manager without
  needing `pod`.
  * It turns on `enable-swift-package-manager` in pubspec.yaml.
  * It removes the CocoaPods build phases, frameworks, xcconfig includes and the workspace entry,
    and deletes the Podfile, Podfile.lock and Pods/.
  * Then it runs `flutter build <platform> --config-only` so Flutter links its Swift package.
  * A platform is skipped when a plugin still has no `Package.swift`. Pass `--force` to migrate it
    anyway.

### Fixes and performance

* **Behaviour changes.**
  * `UNetwork.isOnline` now means a network is attached, as documented. The OS internet check
    (`internet`, `captivePortal`) probes Google/Microsoft servers; where those are filtered it
    reported working connections as offline, and `UHttpClient` refused every request.
  * `UHttpClient` no longer retries a timed-out POST/PATCH (it may already have run on the
    server) and never retries errors that are not network failures. Error messages are localized.
  * `UNavigator.offAll` completes once the page is pushed instead of when it is popped, so
    `UHttpClient.onAuthFailed = () async => UNavigator.offAll(...)` no longer hangs requests.
  * `UNavigator.push(preventDuplicates: true)` now ignores the same page pushed twice within
    600 ms (double taps); it never worked before.
  * `controller.numDouble()` keeps decimals: `"12.5"` is `12.5`, not `125`.
* **Images.** Asset, file, memory and network images decode at the size they are shown while
  keeping their aspect ratio (setting both cache dimensions squashed them). Network images are
  shared through Flutter's image cache: no re-download or re-decode while scrolling, one download
  per URL, the right image when a list item is reused, and a request timeout.
* **State.** `UObx` survives builder exceptions and rebuilds requested during a build. `URxList`,
  `URxMap` and `URxSet` track iteration once and notify once per bulk operation.
* **Storage and startup.** `UStore` no longer hangs `set()` after a failed write and encodes JSON
  values once. `UFileStorage` loads its indexes in parallel and cleans the cache in the background.
  On the web, `initU()` no longer waits on a stalled `version.json`.
* **Requests.** Response bodies are decoded once and large responses are parsed off the UI isolate.
  `UIpgFlow.pay` always completes.
* **Overlays.** `ULoading` and toasts can be shown from `initState`/`build`, and overlays no longer
  close the wrong entry or stay on screen.
* **Widgets.** Visible splash on colored `UContainer`s; `UScaffold` closes the keyboard on taps in
  empty space; `.disabled()` keeps child state; `USkeleton` no longer uses a layer per bone;
  `UBarcode` encodes once; `UPaginatedList` handles refresh races and short pages; time-only
  `UTextFieldDatePicker`; slider, OTP, plate field, webview, scrolling text and tab bar lifecycle fixes.
* **Engines.** Location listeners share one native stream; ISO8583 requests fail as soon as the host
  drops; `ULive` stops reconnecting after `disconnect()`; vector-tile and tile-source caches no
  longer leak or stay broken; the code-scan worker never strands waiting callers.
* **Localization.** Remaining hardcoded English texts are localized (en + fa).

## 3.2.0

Nine pub plugins are replaced by u's own native code on all six platforms, the admin panel is
removed, and the source tree is reorganised. This release has breaking changes; see
**Breaking changes** and **Upgrade notes** at the end of this entry.

### Native engines replace nine plugins

The plugins below are no longer dependencies and are no longer re-exported. Each one is replaced
by Kotlin, Swift (iOS and macOS), C++ (Windows and Linux) and web code inside u. Every call
returns `false` or `null` instead of throwing when the platform can't do it.

* **`UStorage` replaces `shared_preferences`.**
  * Reads are memory lookups.
  * Writes in the same frame are combined into one atomic file replace.
  * Values keep their type: `DateTime`, `Duration`, `Uint8List`, enums and `toJson` objects.
  * Values can have a TTL.
  * Named stores come from `UStorage.open`.
  * Change streams and `listenable<T>()` are available.
  * Secure stores use ChaCha20-Poly1305 (AES-GCM on web) under a master key held by the
    platform key store.
* **`UDevice` replaces `device_info_plus`.** It covers model, OS, a stable id, type (phone /
  tablet / desktop / TV…), locales, time zone and 24-hour clock. `status()` reports battery,
  charging, power saver, thermal state and free RAM/disk. `integrity()` detects root / jailbreak,
  emulators, Frida/Xposed hooks, a debugger and developer mode. `headers` provides `X-Device-*` /
  `X-App-*` headers.
* **`UPackage` replaces `package_info_plus`.** It gives the version, build, `isAtLeast`, first
  launch, `justUpdated`, `previousVersion` and `launchCount`. `installer` reports Play, App Store,
  TestFlight, Bazaar, Myket, Microsoft Store or sideload. `signatureSha256` detects re-signed
  Android builds.
* **`UConnectivity` / `UNetwork` replace `connectivity_plus`.** They report wifi / cellular / VPN /
  ethernet, metered, roaming, cellular generation, bandwidth, RTT and captive portals.
  `whenOnline()` waits for a connection, and `hasInternet()` makes a real round trip.
  `offlineGrace` stops a Wi-Fi → LTE handoff from flashing an offline state.
  `UNetworkBuilder` rebuilds a widget on network changes.
* **`ULaunch` replaces `url_launcher`.**
  * URL modes: `url`, `inApp` (Custom Tabs on Android without `androidx.browser`, Safari view
    on iOS), `external`, `nativeApp` and `withPackage`.
  * Apps: `canOpen`, `isInstalled` and `openApp`.
  * Settings and stores: system `settings` pages, `store` (auto-detects the store) and
    `requestReview`.
  * Compose screens: `email` with attachments, `sms` and `call` (USSD too).
  * Messengers: `chat` for WhatsApp, Telegram, Eitaa, Rubika, Bale, Soroush, Instagram and X.
  * Maps: `map` and `directions` in Neshan, Balad, Google Maps, Waze or Apple Maps.
  * OAuth: `authenticate`, which uses `ASWebAuthenticationSession` on Apple and a popup on web.
  * Deep links: `initialLink` and `onLink`.
* **`UShare` replaces `share_plus`.** It shares text, links (with a rich preview on Apple), files,
  bytes and widget images. iPad and macOS popovers anchor with `originOf(context)`. `to(...)`
  shares straight to one app, and `canShareTo` checks first. `initialReceived` and `onReceive`
  receive shares and "Open with" files. Linux has no share sheet, so it falls back to the
  clipboard or the file manager.
* **`ULocation` replaces `geolocator`.**
  * Reading position: `current` (with an exact failure reason), `position`, `lastKnown` and
    `stream`, including background updates.
  * Permissions: precise vs approximate, `requestPrecise` and `ensureReady`.
  * Geofences that fire in the background, and events received while the app was closed.
  * Sensors and places: compass `heading`, iOS `visits`, and geocoding with `addressOf` / `find`.
  * Math: `distance` and `bearing`.
  * Android uses no Google Play Services; Linux uses GeoClue2.
* **`UNotification` replaces `flutter_local_notifications`.**
  * Show and schedule: `show`, `showRequest`, `progress`, `schedule`, `after`, `daily`, `weekly`
    and `monthlyJalali`. Monthly and yearly repeats can follow the Jalali calendar.
  * Content: action buttons, inline replies, big pictures, groups and Android channels and
    channel groups.
  * Permissions and alarms: exact alarms, provisional / critical permission on iOS, and the
    `full-screen` permission.
  * Badges: on iOS, macOS, Windows, Linux launchers and PWAs.
  * Events: `listen` and `launchEvent`.
  * Android reschedules after a reboot or a time-zone change. Windows toast clicks work after the
    app has closed.
* **`UUUID` no longer depends on `uuid`.** v1, v4, v5, v6, v7 and v8 are generated in pure Dart
  (RFC 9562).
* `initU()` now fills device, package and network info in **one native round trip**, then starts
  notifications.

### New APIs

* **Facades:** `UDownloads` (downloads), `UMedia` (players, sources, subtitles, HLS/DASH,
  library, playlists), `UCamera` (camera screen, photos, video, scanning) and `UScreenGuard`
  (`set(enabled:)` added). `UIso` / `UIsoClient` moved to `lib/utils`.
* **`UApp`:**
  * Device and power: `deviceStatus`, `batteryLevel`, `isCharging`, `isLowBattery`,
    `isPowerSaveMode`, `shouldSaveEnergy`, `freeDiskSpace` and `freeMemory`.
  * Security: `deviceIntegrity`, `isDeviceCompromised` and `isRooted`.
  * Versions: `isVersionAtLeast`, `isVersionOlderThan` and `compareVersions`.
  * System UI: `haptic` (`UHapticType`), `keepScreenOn`, `setFullScreen`, `setOrientations`,
    `setStatusBarLight`, `hideKeyboard` and `exit`.
  * App info: `initPackageInfo`, plus all the new `UPackage` / `UDevice` fields.
* **`ULocalStorage`:**
  * Typed reads: `get<T>`, `getOr`, `getDateTime`, `getDuration`, `getBytes`, `getEnum`,
    `getMap`, `getList`, `getObject` and `getObjects`.
  * Secure values: `setSecure`, `getSecure`, `removeSecure`, `containsSecure` and
    `clearSecure`.
  * Writing: `setAndWait`, `setAll`, `flush`, `update` and `increment`.
  * Expiry: `expire` and `ttlOf`.
  * Watching: `watch` and `listenable`.
  * Removing: `removeAll` and `removeWhere`.
  * Named stores: `openStore`, `store` and `deleteStore`.
* **`UFile`:**
  * Keyed storage: `saveBytes`, `saveString`, `saveJson`, `saveCache`, `saveSecure` and their
    `read*` counterparts, plus `readStream`.
  * File operations: `copy`, `move`, `delete`, `deleteAll`, `deleteExpired`, `exists`, `sizeOf`
    and `pathOf`.
  * Opening and exporting: `open`, `reveal`, `saveAs`, `saveToDownloads`, `exportFile` and
    `importFile`.
  * Storage management: `excludeFromBackup`, `freeSpace`, `trimCache`, `storageUsage`,
    `storageKeys`, `storageEntries` and `openStoragePage`.
* **`UValidators`:** `cardNumber`, `iban`, `matchController` and `isValid`.
* **Helpers:** `UThrottler`, `URetry`, `UTimezone.offsetText`, and `UEncryption.sha1Bytes`,
  `sha256Bytes`, `hmacSha256Bytes` and `randomBytes`.
* **`UMaterialApp`:** new `title`, `builder`, `routes`, `onGenerateRoute`, `navigatorObservers`
  and `localizationsDelegates` parameters.

### New widgets

* **Async:** `UAsyncBuilder` (loading / error + retry / empty / data), `UStreamView`,
  `UPaginatedList` (infinite scroll with pull-to-refresh), `UOnlineBuilder`, `UOfflineBanner` and
  `UNetworkBuilder`.
* **Building blocks:** `USkeleton`, `UAvatar`, `USearchField` (debounced) and `UCopyText`.

### Extensions

* **`BuildContext`:** `screenSize`, `isRtl`, `locale`, `responsive`, `isKeyboardOpen` and
  `hideKeyboard`.
* **`DateTime`:**
  * Checks: `isToday`, `isYesterday`, `isTomorrow`, `isPast`, `isFuture` and `isSameDay`.
  * Boundaries: `startOfDay`, `endOfDay` and `startOfMonth`.
  * Math: `addMonths`, `age` and `daysUntil`.
  * Other: `copyWith` and `toJalaliFormat`.
* **`Iterable`:** `groupBy`, `distinctBy`, `chunked`, `sumBy`, `averageBy`, `minBy`, `maxBy`,
  `separatedBy`, `orEmpty` and `where`.
* **`List<Widget>`:** `withSpacing` and `withDividers`.
* **`Map`:** `getOr`, `pick`, `omit`, `removeNulls` and `deepMerge`.
* **`num`:**
  * Durations: `ms`, `seconds`, `minutes`, `hours`, `days` and `delay`.
  * Formatting: `toBKMG`, `toHuman`, `withCommas`, `toPersianWords`, `toClock` and `twoDigits`.
  * Percentages and ranges: `toPercent`, `percentOf` and `between`.
  * Other: `toDateTime`.
* **`Duration`:** `toClock`.
* **`String`:**
  * Checks: `isBlank`, `isNullOrBlank`, `isPersian` and `hasPersian`.
  * Transforms: `normalizePersian`, `capitalize`, `toTitleCase`, `toSlug`, `mask`, `reversed`
    and `orIfBlank`.
  * Parsing: `toIntOrNull`, `toDoubleOrNull`, `toDateTime`, `toColor`, `toHex` and `countOf`.
* **`Widget`:**
  * Layout: `center`, `sized`, `flexible`, `sliver` and `opacity`.
  * State: `visible`, `disabled`, `tooltip` and `hero`.
  * Clipping and effects: `clipRadius`, `clipCircle` and `skeleton`.

### CLI (`dart run u:app`)

* **New `share-target`** registers the app to receive shares and "Open with" files on Android, iOS
  and macOS, for `UShare.onReceive`. It takes `image`, `video`, `audio`, `text`, `pdf`, `any` or
  MIME types.
* **New `query-schemes`** adds iOS `LSApplicationQueriesSchemes` and Android `<queries>` packages
  so `ULaunch.canOpen` and `isInstalled` can see other apps.
* **New `full-screen` permission**, bringing the total to 33. Permissions can now add Android
  `<service>` entries, and print store-review notes.

### Platform / build

* **Android manifest:** the plugin now declares `ACCESS_NETWORK_STATE`, `RECEIVE_BOOT_COMPLETED`,
  the geofence, notification and boot receivers, and a scoped `<queries>` block for browsers,
  dialer, maps, stores and messengers. It does not use `QUERY_ALL_PACKAGES`.
* **Android build:** `consumer-rules.pro` lets apps without ARCore pass R8.
* **iOS / macOS:** a `PrivacyInfo.xcprivacy` privacy manifest declares the UserDefaults, disk
  space, boot time and file timestamp APIs.
* **Windows:** links `iphlpapi`, `ws2_32`, `version`, `propsys`, `gdi32` and `user32`.
* **Requirements:** Flutter ≥ 3.47.0, Dart ≥ 3.12.0.

### Project layout

* **`lib/src/<feature>/`** holds the engines and channels. It replaces `lib/plugins/`, the
  top-level `lib/cli/` and `lib/iso8583/`, `lib/models/` and `lib/utils/files|web`.
* **`lib/utils/`** holds only the documented static helpers.
* **`lib/components/`** holds the widgets.
* **Engine splits:** the barcode encoders moved to `src/barcode`, the crypto algorithms to
  `src/crypto`, and the media engine was split into `src/media` (controller, library, HLS/DASH
  and playlist parsers, subtitles, tags, text decoding).
* **Docs:** every public member now has a one-line doc comment with an example, and with the
  permission and platforms it needs.

### Breaking changes

* **Re-exports removed.** `connectivity_plus`, `device_info_plus`, `flutter_local_notifications`,
  `geolocator`, `package_info_plus`, `share_plus`, `shared_preferences` and `url_launcher` are no
  longer re-exported. Code that used their types (`Position`, `SharedPreferences`, `launchUrl`,
  `PackageInfo`, `ShareResult`, …) through `package:u/utilities.dart` must use the u APIs or add
  the package itself.
* **`UApp` types changed.** `UApp.packageInfo` is a `UPackageInfo` and `UApp.deviceInfo` is a
  `UDeviceInfo`. `UApp.initDeviceInfo()` is removed, because `initU()` does it.
* **Removed types:** `UInternetConnectionChecker`, `UInternetConnectionStatus`,
  `UAddressCheckOptions`, `UAddressCheckResult`, `UOs` and `UUpdateResponse`.
* **Renamed or replaced members:**

| Before | Now |
| --- | --- |
| `ULocation.getUserLocation()` | `ULocation.position()` / `current()` |
| `UNotification.showNotification(...)` | `UNotification.show(id, title:, body:)` |
| `UNetwork.hasWifi()` / `hasCellular()` / `hasVpn()` / `hasEthernet()` / `hasBluetooth()` (async) | `UNetwork.isWifi` / `isCellular` / `isVpn` / `isEthernet` / `isBluetooth` (sync) |
| `UNetwork.hasAnyConnection()` / `hasNetworkConnection()` | `UNetwork.isOnline`, or `await UNetwork.hasInternet()` |
| `ULaunch.whatsApp` / `telegram` / `instagram` | `ULaunch.chat(UMessenger.whatsapp, …)` |
| `ULaunch.shareText` / `shareFile` / `shareWith*` | `UShare.text` / `file` / `to(UShareTarget.…)` |
| `UShare.xFiles(...)` / `wasShared(result)` | `UShare.files(...)` / `result.isSuccess` |
| `UFile.showImagePicker` / `showFilePicker` | `UFile.pickImage` / `pickFiles` |
| `ULocalStorage.getIfNotExpired` / `setBatch` | `ULocalStorage.get<T>` / `setAll` |
| `context.size` | `context.screenSize` |
| `UUpdateDialog.checkAndShow(UUpdateResponse, …)` | `UUpdateDialog.checkAndShow(U.appSettings.appVersions, …)` |

### Upgrade notes

* **Saved data is not migrated.** Values that earlier versions saved through `shared_preferences`
  (tokens, locale, dark mode and anything written with `ULocalStorage`) are not carried over to
  `UStorage`, so existing users start signed out with default settings after updating.
* **Scheduled notifications are not migrated.** Notifications that `flutter_local_notifications`
  scheduled are not re-armed, so schedule them again after upgrading.
* **Run `dart run u:app doctor` after upgrading.** To use the new features, also run
  `permission add …`, `share-target` and `query-schemes`.

## 3.1.0

* **Drawing on PDFs, EPUBs and videos.** New `UDocShapeLayer` / `UDocDrawToolbar` /
  `UDocDrawController`: pen, highlighter pen, area highlight (manual highlighting anywhere), line,
  arrow, double arrow, rectangle, rounded rectangle, ellipse/circle — each with no fill, light fill,
  solid fill or white "cover" fill — text boxes typed directly on the page, and sticky notes. Colour,
  thickness, opacity, dashes, bold and font size; Shift / "Keep proportions" for squares, circles and
  45° lines. Select to move, drag the corner to resize, recolour, fill or delete; eraser; undo/redo
  (a drag is one undo step); Delete, Esc and Ctrl/Cmd+D shortcuts.
* Drawings are saved in the **same annotation string** as highlights and bookmarks
  (`UDocAnnotationController.export()` → `"shapes"`, `UMediaNotesController.export()` → `"shapes"`),
  so storing that one string (e.g. in SharedPreferences via `ULocalStorage`) and passing it back
  restores everything. Geometry is normalised, so drawings stay in place at any zoom or window size.
* `UPdfViewer`: ✎ button in the toolbar (`enableDrawing`, `drawController`; pass a controller with
  an active tool to open in drawing mode). While drawing, one-finger drags draw and the wheel,
  trackpad and scroll thumb still scroll. The file-writing editor tools (`enableAnnotations: true`,
  `UPdfEditorPage`) are unchanged.
* `UEpubReader`: the same tools per paragraph (anchored to the paragraph, width-normalised, and kept
  in place when a paragraph is split across pages); drawing never starts a text selection.
* `UVideo` / `UVideoWithNotes`: ✎ in the player pauses and draws on the frame (letterboxing
  excluded). Each drawing shows for a chosen time (2 s, 5 s, 10 s, 30 s or until the end) and
  appears on the seek bar.
* Viewer hotkeys (space, arrows…) no longer fire while typing in a text box.

* **Document annotations (PDF & EPUB).** New shared `UDocAnnotationController` with highlight,
  underline, strike-through, squiggly, border and note markups, page/position bookmarks, undo/redo,
  local persistence, `export()`/`import()` (base64 JSON for server sync, newest-wins merge) and import
  of the legacy SinApp `{"markers":…,"pageMarks":…}` format. Reusable `UDocAnnotationsPanel`,
  `UDocBookmarksPanel`, `UDocSelectionMenu`, `UDocMarkupMenu`, `UDocNoteEditor`, `UDocWatermark`,
  `USecureArea`.
* **Fix: Persian/Arabic PDF highlighting.** Text runs are rebuilt with per-character rectangles and
  proper visual→logical bidi reordering (numbers, Latin inside RTL, ZWNJ, diacritics), `/ActualText`
  is honoured, and runs whose glyph metrics look wrong fall back to whole-line boxes (pdfrx approach).
  `UDocTextGeometry.auto | precise | box` is selectable in the viewer settings.
* **`UPdfViewer`**: sidebar (thumbnails, outline, notes, bookmarks, search with snippets), selection
  with mouse/touch/keyboard (double/triple click), two-page & cover spreads, smooth pinch/trackpad/
  ctrl-scroll zoom, scroll thumb, page indicator, `allowCopy`, `secure`, watermark, `pageOverlayBuilder`,
  keyboard shortcuts, legacy-annotation placement.
* **`UEpubReader`**: the same markup tools on reflowable text (anchored to block + offsets, survive
  re-flow and paged mode), grouped multi-paragraph selections, position bookmarks, block-level search,
  exact jump to TOC/footnote anchors, span-preserving pagination, full typography settings, image
  zoom, time-left estimate. Fixes: tap-to-toggle never fired under `SelectionArea`, dark-theme text.
* **Video**: `UMediaNotesController` + `UMediaNotesPanel` (timestamp notes, seek-bar markers, overlays,
  SRT/Markdown export, legacy import), `UVideoWithNotes`, resume position, ±seek buttons, quick speed
  menu and fine speed slider, desktop hover/volume slider/scroll-wheel volume, mouse double-click
  fullscreen, `UMovingWatermark`, `secure`, Android auto picture-in-picture + PiP state events,
  iOS PiP that waits until possible, hls.js on web browsers without native HLS.
* Graceful errors when a platform has no media backend; replay after completion.
* **Fixes after QA:** PDF selection/markup boxes floated above the text (Chrome/Skia writes a positive
  font Descent — metrics are now sanitised; older saved markups are re-placed automatically, guarded
  by a pixel-coverage test); EPUB crash "SelectionListenerNotifier is already registered" when a
  paragraph got its first markup; EPUB markups drawn at the wrong x on short/list paragraphs and
  spilling into margins (painter now uses the paragraph's real width and one trimmed box per line);
  EPUB menu buttons lost the selection on web/desktop; debug assertions from ListTiles on coloured
  sidebars; page counters in RTL; mouse drag selection starting late; search snippet highlight offset.
* **Audio player:** ±seek buttons, timestamp notes with seek-bar markers, resume position, fine speed.

## 3.0.0

* **new `dart run u:app` CLI** to change the host app's native settings on Android, iOS, macOS,
  Linux, Windows and web from one command: `name`, `id` (moves `MainActivity` to the new package),
  `min-sdk`, `target-sdk`, `compile-sdk`, `ndk`, `java`, `version`, `bump`, `description`,
  `permission add/remove/list` (32 friendly names such as `camera` / `location` / `internet`, mapped
  to manifest entries, Info.plist usage strings, background modes and macOS entitlements),
  `orientation`, `deep-link`, `team`, `binary`, `company`, `copyright`, `web-color`, Android release
  `signing`, plus `info` and `doctor`. Supports `--platforms` and `--dry-run`, keeps file formatting,
  and is idempotent.

* **Fix: signing out no longer deletes the user's files on desktop.** `UFileStorage` used
  `getApplicationDocumentsDirectory()`, which is the user's own `~/Documents` on Windows, Linux and
  unsandboxed macOS, and `clear()` (called by `UAuth.signOut`) deleted every `.txt` file there.
  Storage now lives in the app's private support/cache directories; existing data is migrated once.
* new `UDownloadManager` replacing `UDownload` and the media-only download manager: silent fetches,
  a persistent queue, segmented multi-connection downloads with dynamic re-splitting, safe resume
  (`If-Range`), pause/resume across restarts, priorities, per-host limits, speed limits, wifi-only,
  scheduling, mirrors, checksums, `sourceId` downloads whose URL is never stored, and hand-off to
  the OS (Android DownloadManager, Apple background URLSession, Windows BITS).
* destinations: memory, private storage, cache, the encrypted vault (encrypted while downloading),
  the user's Downloads (MediaStore on Android, Files app on iOS, the browser on web), a path, or
  "save as".
* `UFileStorage` rewritten: `support` / `cache` (LRU, size cap) / `vault` (streaming
  ChaCha20-Poly1305 or WebCrypto AES-GCM with per-file keys) / `temp` buckets, hashed file names,
  atomic writes, expiry, MIME types, checksums, ranged streaming reads, and IndexedDB on the web.
* new native `u/files` channel on all platforms: free space, save-as dialogs, open / reveal,
  keep-awake (Android dataSync foreground service with progress), key-store secrets.
* new widgets: `UDownloadManagerPage`, `UDownloadTile`, `USegmentProgressBar`, `UDownloadButton`,
  `UAddDownloadSheet`, `UDownloadSettingsSheet`.
* new `UHasher` (streaming MD5 / SHA-1 / SHA-256) and `UChaCha20Poly1305`.
* breaking: `UFileStorage.getBytesSync`, `getDatKeys` and `getDatPaths` were removed; the other 2.x
  names remain as deprecated aliases. `UDownload` is a deprecated wrapper over `UDownloadManager`.

## 2.0.4

* added AR and 3D with no pub packages: ARCore + a built-in OpenGL ES 3 glTF renderer (Android),
  ARKit + RealityKit (iOS), WebXR + a built-in WebGL2 renderer (web).
* `UArController` / `UArView`: surfaces (floor, table, wall, ceiling), hit testing, anchors, nodes
  (glTF / USDZ models, primitives, images, videos, Flutter widgets), animations, depth and people
  occlusion, light estimation, image / object / face / body tracking, Geospatial and GPS + compass
  anchors, Cloud Anchors, world maps, collaboration, snapshots, recording, OCR and code detection.
* ready-made widgets: `UArScene`, `U3DViewer`, `UArGeoView`, `UArMeasure`, `UArFaceTryOn`,
  `UArImageTrigger`, `UArCodeView`, `UArOverlayLayer`, `UArGate` and `UArExperiences`.
* `UAr.scanRoom` (RoomPlan), `UAr.captureObject` (Object Capture), `UAr.openNativeViewer`
  (Scene Viewer / AR Quick Look).

## 2.0.3

* added `UJalaliDatePicker` with three flavours: `classic` (the original `JalaliDatePickerDialog`),
  `material` (a Jalali clone of Flutter's own Material date picker, with month paging, year grid
  and keyboard entry) and `spinner` (an iOS style three wheel picker as a bottom sheet or dialog).
* `UTextFieldDatePicker` gained `jalaliType`, `spinnerAsDialog` and `helpText`; `jalali: true` now
  opens the material flavour by default.
* `JalaliFormatter` now exposes its month and weekday name tables, plus Latin variants.

## 2.0.2

* added example project

## 2.0.1

* converted the package to Plugin to be able to provide native codes

## 0.1.0

* First release as the `u` **plugin** (successor to the `Utilities-flutter` package), adding
  native platform code alongside the Dart toolkit.
* **ScreenGuard**: native screenshot / screen-recording prevention on Android, iOS, macOS and
  Windows (safe no-op on Linux and web), with `onScreenshot` / `onScreenRecording` callbacks.
* Established the `lib/plugins/<feature>/` + per-platform handler convention for native features.
* Full multi-page example gallery and a complete README covering every capability area.
