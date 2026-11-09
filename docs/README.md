# Docs demo

A neutral todo app whose only job is to be the recording target for screenshots in the Ruby Native feature docs. Generic enough that captures show the feature, not the product.

Do not promote. Do not deploy. Do not register with the Ruby Native platform.

## Run

```sh
bin/setup
bin/dev
```

The dev server binds to **port 3004** so it doesn't collide with Beervana, Coffee, Habits, or the platform.

The gem is loaded from the local umbrella via `gem "ruby_native", path: "../../gem"`, so changes to `Ruby-Native/gem` are picked up immediately.

## Sign in

```
email:    joe@masilotti.com
password: password123
```

## Shot surface

Docs screenshots are captured from `/shots/list`, `/shots/detail`, and
`/shots/form`, not from the product pages below. Every native element on those
three is **off** unless a query param turns it on, so a capture shows the one
feature its docs page documents and nothing else. The URL is the whole recipe,
which means adding a screenshot never means editing Ruby.

```
/shots/list?tabs=1&navbar=Today
/shots/list?fab=1&navbar=Today
/shots/detail?back_button=1
/shots/form?navbar=New+todo&form=1&submit=Save
```

Don't compose these by hand. The platform app has a builder at `/dev/screenshots`
with a preset per docs shot, a toggle per param, a live URL, and a Run button
that stages the result on a booted simulator. The presets live in
`platform/docs/screenshots.yml`, which is the manifest of record.

| Param | Renders |
|---|---|
| `tabs=1` | `native_tabs_tag` |
| `navbar=Today` | `native_navbar_tag("Today")`. Omit for a title-less bar. |
| `segments=Today,Upcoming,Anytime` | Navbar segments, first selected |
| `menu=Edit profile:pencil,Sign out:logout!` | Ellipsis navbar menu |
| `title_menu=Inbox:tray,Archive:archivebox` | Title dropdown, first selected, `action: :replace` |
| `button=pencil` | Trailing navbar icon button |
| `share=1` | Navbar share button |
| `submit=Save` | Navbar submit button |
| `fab=1` | `native_fab_tag` |
| `badge=3` | `native_badge_tag(tab: 3)` |
| `back_button=1` | `native_back_button_tag` in a web header |
| `toast=Marked as done` | `native_toast_tag` |
| `form=1` | `native_form_tag` |
| `keyboard=toolbar` \| `keyboard=hidden` | Autofocuses the first field. `hidden` also emits the toolbar-off signal. |
| `content_menu=Complete:checkmark.circle,Delete:trash!` | `native_menu_tag` on every row |
| `open=content_menu` | Clicks the first in-content menu anchor after load, so the shot shows the menu open |

Menu entries are `Title`, `Title:icon`, or `Title:icon!` for a destructive one.
Icons are SF Symbol names; `ShotsHelper::ANDROID_ICONS` maps them to Material
names, because an SF Symbol renders as a missing glyph box on Android.

Routed in development only, and never when `RUBY_NATIVE_TEST_SUPPORT` is set,
so a capture can never show a test surface. Sign-in is skipped: the pages read
the seeded user directly.

The list and detail screens render two named seeded todos
(`ShotsController::ROWS`) rather than "the first two", so reordering the seeds
can't silently reshoot every capture. Nothing on these screens derives from
`Date.current`, which is why there are no due chips: a capture has to render
identically whenever it runs.

`open=content_menu` works because RubyNative.js opens an in-content menu from an
ordinary click listener with no `isTrusted` check, so the page can click its own
anchor. Navbar and title menus have no such path: those live on real bar buttons
and still need a native tap.

The back button is forced visible in CSS rather than by setting `can-go-back` on
the body. That class is owned by the native side (`RubyNative.setCanGoBack`), so
a deep-linked shot, which has no history to pop, gets it stripped right after
load.

Detail shots are staged behind `/shots/list`, which the driver walks first. The
nav bar's own back button is decided from the real `WKWebView` back list, so
nothing the page does can conjure it; only an actual previous page can. See
`Docs::Shots::WARMUP` in the platform app.

## What lives where

The product pages below are what the UI test suites run against. They are no
longer the capture target; see the shot surface above.

| Doc page | Where in the app |
|---|---|
| `tabs.md` | Bottom tab bar visible from any tab |
| `navbar.md` | Inbox (title + leading menu + trailing button), Profile (title + leading menu), Edit profile (title + submit button), Today (segments) |
| `forms.md` | New todo form (`/todos/new`), Edit todo form, Edit profile form. `native_form_tag` marks each. |
| `badges.md` | Inbox tab badge, driven by `native_badge_tag(tab: pending_count)` on every page |
| `fab.md` | Today tab. Plus icon links to new todo. |
| `back-buttons.md` | Todo show page, Normal Mode |
| `appearance.md` | Any page. Toggle Simulator dark mode for the pair. |
| `permissions.md` | Edit profile -> Profile photo file input triggers iOS camera permission dialog |
| `haptics.md` | Todo show -> Mark as done button (`:success`), Mark as not done (`:impact`) |

## What lives elsewhere

- IAP and Advanced Mode captures come from Beervana, not here.
- OAuth not wired up.

## CI test support

The umbrella `bin/ci` boots this app as the target for native UI test suites. Two env vars control test-only behavior:

- `RUBY_NATIVE_MODE` sets `app.mode` in `config/ruby_native.yml` (rendered through ERB). Defaults to `normal`; set `advanced` to boot an Advanced Mode instance.
- `RUBY_NATIVE_TEST_SUPPORT=1` reveals the Testing link on the profile page. That link opens `/testing`, a page holding everything not tied to a recording page: overscroll colors, external links, and a color scheme indicator. Recordings never set the env var, so they never see any of it.

`/testing/push` is the only page carrying `native_push_tag`. Notification permission is one-shot per install, so keeping it off `/testing` means the push test is the only one that can consume the prompt.

Each CI instance gets its own database via `DATABASE_URL` so concurrent suites never share mutable state with each other or with `bin/dev`:

| Instance | Port | Database |
|---|---|---|
| iOS, Normal | 3004 | `sqlite3:storage/ci_ios_normal.sqlite3` |
| iOS, Advanced | 3014 | `sqlite3:storage/ci_ios_advanced.sqlite3` |
| Android, Normal | 3024 | `sqlite3:storage/ci_android.sqlite3` |

## Running a Testing page by hand

To poke at a `/testing` page on a simulator or emulator outside `bin/ci`, boot an Advanced instance with the Testing link visible. From the umbrella, the `docs-advanced-testing` entry in `.claude/launch.json` does this, or:

```bash
RUBY_NATIVE_MODE=advanced RUBY_NATIVE_TEST_SUPPORT=1 bin/dev
```

Then point a local shell build at port 3004. Both commands run from `native/`, and both build whatever branch that checkout is on.

**iOS Simulator.** Build the `App` scheme with the URL passed in, then install and launch:

```bash
xcodebuild build -workspace app/ios/RubyNative.xcworkspace -scheme App -configuration Debug \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' -derivedDataPath app/ios/DerivedData/docs-testing \
  RUBY_NATIVE_URL='http://localhost:3004' CODE_SIGNING_ALLOWED=NO
xcrun simctl install booted app/ios/DerivedData/docs-testing/Build/Products/Debug-iphonesimulator/RubyNative.app
xcrun simctl launch booted app.rubynative.preview
```

**Android emulator.** Reverse the port so `localhost` on the emulator reaches the Mac, then install the `app` flavor. The `docsUrl` and `docsApplicationId` properties win over `app/build.local.properties`, so a local file pointed at another app doesn't leak in, and the separate application ID keeps it from replacing anything else installed:

```bash
adb reverse tcp:3004 tcp:3004
cd packages/android/RubyNative && \
  JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home" ./gradlew :app:installAppDebug \
  -PrubyNative.docsUrl=http://localhost:3004 -PrubyNative.docsApplicationId=com.rubynative.docstesting
adb shell monkey -p com.rubynative.docstesting -c android.intent.category.LAUNCHER 1
```

Sign in as `joe@masilotti.com` / `password123`, then Profile, then Testing.

## Modal flows (`/testing/modal`)

A three-step "add player" flow for checking how Advanced Mode presents multi-step modals. Step 1 is reached by a link, step 2 by a GET form submit, and step 3 by a POST redirect. Step 3 has three finish buttons: `recede_or_redirect_to`, `refresh_or_redirect_to`, and a plain `redirect_to` back to the flows page. All three go back to `/testing/modal`.

The flows page has four entries:

- **Marked link:** carries `data-native-presentation="modal"`, and the steps reached by a form render `native_presentation_tag :modal`. The whole flow stays in one modal. Needs a shell build with declared modals (the `secure-session` branch, until it merges).
- **`/new` rule:** only step 1 ends in `/new`, so only step 1 matches the bundled modal rule. Steps 2 and 3 close the modal and push on the main stack.
- **Plain link:** the control. Every step pushes.
- **Every step ends in `/new`:** every step matches the bundled rule, so the whole flow stays in one modal. This stands in for every page declaring itself modal.

Nothing here is covered by a UI test yet.
