# T3 Code usage mod

A frontend-only mod for [T3 Code](https://github.com/pingdotgg/t3code) that shows, under every finished assistant response:

- **Respuesta / Response** – share of each model in that response (subagents and advisor included), tokens and cost.
- **Hilo / Thread** – the same, accumulated over the whole thread, with percentages per model.
- **Semana / Week** – an *estimate* of how much of each subscription's weekly quota the response and the thread used. Providers do not report quota per response, so it is the provider's used weekly percent split by the scope's share of that provider's priced spend over the last 7 days. Hover for the details.

It reads the local transcripts / databases of Claude, Codex, OpenCode and Antigravity with the same parsers T3 uses for its Usage page. Nothing leaves your machine.

## How it works

T3 Code has no plugin system, but the desktop app can load its UI from a dev server (**View → Use Custom Frontend…**) while keeping its bundled server. This repo is a patch for the T3 Code web app plus a small Vite dev middleware (`/__t3-thread-usage/records`) that serves per-session usage records to the UI. It does **not** touch the server or the desktop app.

## Install

Requirements: a T3 Code checkout at the same version as your installed app, and **Node 26** (the desktop app signs custom frontends with ML-DSA, which Node 22 cannot do).

```sh
git clone https://github.com/pingdotgg/t3code.git
cd t3code
git checkout v0.1.18-nightly.20261219.6465   # the tag matching your installed nightly
git clone https://github.com/dsbelda/t3code-usage-mod.git ../t3code-usage-mod
../t3code-usage-mod/apply.sh .
pnpm install
vp run dev:web                                # keep running; serves http://127.0.0.1:5733
```

Then in T3 Code: **View → Use Custom Frontend…**, paste `http://127.0.0.1:5733`, **Trust and Use**.
To go back: **View → Restore Bundled Frontend**.

## Launching it again (after a reboot)

T3 Code remembers the custom frontend choice, but the dev server does not start by itself. After turning the computer on, start the dev server again and keep its window open:

- **Finder:** double-click `start-dev.command` in this folder (`~/Developer/t3code-usage-mod`). It uses Node 24+ from Vite+ even if your shell's default `node` is older, and defaults to the checkout at `~/Developer/t3code`.
- **Terminal:** `~/Developer/t3code-usage-mod/start-dev.command` (or `./start-dev.command /path/to/t3code` for another checkout).

Wait for `Local: http://127.0.0.1:5733/`, then open T3 Code. If T3 Code was already open before the server started and shows the recovery page, press ⌘R (or choose **View → Use Custom Frontend…** with the same URL). Closing the terminal window stops the mod; T3 Code falls back to its bundled frontend on the next reload or with **View → Restore Bundled Frontend**.

## Option B: static build (no dev server, use "Browse…")

If you prefer not to keep the Vite dev server running, build a static folder and pick it with **View → Use Custom Frontend… → Browse…**. The UI then reads usage from a tiny local helper process (loopback only, only answers the desktop app's own origin).

```sh
./build.sh /path/to/patched/t3code        # produces ./build
./start-helper.sh /path/to/patched/t3code # keep running (Node 26); listens on 127.0.0.1:5744
```

Select the `build` folder in T3 Code. If the helper is not running, the line under each response shows `Sin desglose: helper no disponible (reason)` and falls back to the totals T3 already provides.

## Updating T3 Code

The UI you load comes from your checkout, so after the app updates, check out the matching tag, run `apply.sh` again (fix the patch if the files moved), and restart the dev server.

## Limits

- Needs either the Vite dev server (option A) or the helper process (option B) running.
- The weekly figure is an approximation: the provider's used weekly percent split by the scope's share of that provider's week. It is weighed by priced spend when the provider is fully priced, and by tokens otherwise (unpriced models, or providers that publish no weekly quota window).
- Nothing starts automatically at login yet; run `start-dev.command` after a reboot.

## Resumen (ES)

Mod solo de frontend para T3 Code: debajo de cada respuesta muestra el reparto por modelo de la respuesta y del hilo, y una estimación del % de la cuota semanal de cada suscripción. Se carga con *View → Use Custom Frontend…* apuntando al Vite de tu copia del repo. No modifica el servidor ni la app instalada.
