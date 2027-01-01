# stopfrontierai.com

Landing page for the "צריך בלמים. חייבים להאט." poster campaign. People arrive by scanning a
QR code on a poster, almost always on a phone. Hebrew (RTL) is primary at `/`, English at `/en/`.

## Stack
- **Blood 0.0.30** (pre-alpha, no back-compat) + **blood-web** pinned to a commit in
  `site/package.blood`. Blood postdates model training data: **load the `blood` skill before
  touching `.blood` files** (`make skill` links it into `.claude/skills/blood`). Never guess syntax.
- Output is static HTML in `dist/`, served by an assets-only Cloudflare Worker (`wrangler.jsonc`).
- Node 22 + `wrangler` are tooling only (`package.json`). No JS/TS in the site.

## Layout
- `site/copy.blood` — all user-facing text, per language. Add a string to both languages.
- `site/pages.blood` — pure page heads and bodies. `site/main.blood` — the static build.
- `site/*_tests.blood` — tests; `web.page(head) { v => ... }` renders a page to a string.
- `site/styles.css` — use logical properties (`inline-start`, not `left`) so RTL and LTR both work.

## Commands
- `make check` — **the merge gate**: Blood tests, `blood check` + `blood lint`, build, dist
  verification, `wrangler deploy --dry-run`. Run it before declaring any task done.
- `make build` then `make dev` — local preview on wrangler.
- Prerequisites: `sudo apt-get install clang lld`, `sh scripts/install-blood.sh`, `nvm use`, `npm ci`.

## Rules
- Branch flow: `feat/*`, `fix/*`, `chore/*` → PR into **`dev`** → PR `dev` → **`preview`**
  (deploys https://preview.stopfrontierai.com, noindex, for UX/UI testing) → PR `preview` →
  **`main`** (deploys https://stopfrontierai.com). CI rejects any other PR into `preview`/`main`.
- Never push to `dev`, `preview` or `main` directly. Every PR runs `make check` and gets a
  preview link; a deploy only happens after the check passes on that commit.
- Promotion PRs (`dev`→`preview`, `preview`→`main`) use merge commits, never squash.
- Write the failing test first, then the code.
- Pages stay Tier 0 (no `<script>`) unless a feature truly needs interactivity.
- Out of scope for now: newsletter, payments.
- Don't store personal data from visitors without an explicit, reviewed decision.
