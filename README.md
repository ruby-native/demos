# Demo apps

Five Rails apps demonstrating the `ruby_native` gem across different frontend frameworks and modes.

| Demo | Directory | Concept | Framework | Mode | Port |
|---|---|---|---|---|---|
| [Beervana](https://apps.apple.com/us/app/beervana-pdx-brewery-passport/id6760509246) | `beervana/` | Brewery passport | Hotwire | Advanced | 3001 |
| Daily Grind | `coffee/` | Coffee ordering | React + Inertia | Normal (or Advanced) | 3002 |
| Habits | `habits/` | Habit tracker | Vue + Inertia | Normal (or Advanced) | 3003 |
| Docs demo | `docs/` | Todo app | Hotwire | Normal (or Advanced) | 3004 |
| Shelf | `showcase/` | Book library | Hotwire | Advanced | 3005 |

## Beervana (`beervana/`)

A Portland brewery passport app. Track visits, explore neighborhoods, and discover new breweries. Advanced Mode for native push/pop screen transitions, with signal elements driving the tab bar, navigation bar, menus, and the profile edit form's submit button.

- **Stack:** Rails, Hotwire, Tailwind CSS
- **Mode:** Advanced (signal elements via ERB helpers)
- **Port:** 3001
- **Production:** [beervana.app](https://beervana.app)
- **App Store:** [Beervana on the App Store](https://apps.apple.com/us/app/beervana-pdx-brewery-passport/id6760509246)

## Daily Grind (`coffee/`)

A coffee shop ordering app. Demonstrates that Normal Mode signal elements work with any frontend framework, not just Hotwire.

- **Stack:** Rails 8.1, Inertia Rails, React 19, Vite, Tailwind CSS 4
- **Mode:** Normal (signal elements via React components)
- **Port:** 3002 (Vite on 3102)
- **Start:** `bin/dev` (uses foreman)
- **Login:** `demo@example.com` / `password`

## Habits (`habits/`)

A habit tracker app. The simplest possible Ruby Native setup. Signal elements in HTML, no JavaScript bridge code.

- **Stack:** Rails 8.1, Inertia Rails, Vue 3, Vite, Tailwind CSS 4
- **Mode:** Normal (signal elements via data attributes)
- **Port:** 3003 (Vite on 3103)
- **Start:** `bin/dev` (uses foreman)
- **Login:** `user@example.com` / `password`

## Docs demo (`docs/`)

A neutral todo app whose only job is to be the recording target for screenshots in the feature docs, and the server the native UI test suites run against. Generic enough that captures show the feature, not the product.

Not promoted, not deployed, not registered with the Ruby Native platform. See [`docs/README.md`](docs/README.md) for which doc page maps to which screen, and for the `RUBY_NATIVE_MODE` and `RUBY_NATIVE_TEST_SUPPORT` env vars.

- **Stack:** Rails, Hotwire
- **Mode:** Normal by default, Advanced via `RUBY_NATIVE_MODE=advanced`
- **Port:** 3004
- **Login:** `joe@masilotti.com` / `password123`

## Shelf (`showcase/`)

A book library app. The Advanced Mode showcase used for marketing screenshots and the hosted demo.

- **Stack:** Rails, Hotwire, Tailwind CSS
- **Mode:** Advanced
- **Port:** 3005
- **Login:** `demo@example.com` / `password`

## Setup

From any demo directory:

```bash
bundle install
bin/rails db:setup
bin/dev
```

The Daily Grind and Habits demos also need `npm install` before first run.

## Developing against a local gem

The GitHub-sourced demos (Beervana, Daily Grind, Habits, Shelf) keep `gem "ruby_native", github: "Ruby-Native/gem", branch: "main"` in their Gemfiles for good. To run one against a local gem checkout, set a Bundler local override once in that demo:

```bash
bundle config set --local local.ruby_native ../../gem
```

Bundler then loads the gem's working tree, uncommitted edits included. Never switch a demo Gemfile to `path:` for testing; it's easy to commit and it breaks the deployed demos. The docs demo is the exception: it commits `path: "../../gem"` because it's the CI target.

- The override requires the gem checkout to be on `main`.
- After a gem commit, run `bundle install` in the demo to move the lock's revision to the local HEAD.
- Never amend or rebase a gem commit a demo has booted against: the lock points at the old SHA and the demo won't boot. To recover, set the lock's `revision:` to `git -C ../../gem rev-parse main` and run `bundle install`.
- Before deploying a demo, push gem `main` so the lock's revision exists on GitHub.

## Rails 8 sign-in rate limit

The Rails 8 authentication generator adds `rate_limit to: 10, within: 3.minutes, only: :create` to `SessionsController`. A test harness that signs in over and over trips it: the POST redirects back to the sign-in form, the server log says "Filter chain halted", and nothing shows in the app, so it looks like a sign-in bug. Shelf guards the limit with `if Rails.env.production?`; do the same in any demo before looping a sign-in test against it, and check the server log before blaming the app.
