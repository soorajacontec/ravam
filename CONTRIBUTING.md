# Contributing to RAVAM

Thanks for helping. RAVAM is a single-file web app (no build step, no runtime dependencies) with an Electron wrapper for desktop builds.

## Reporting bugs and ideas

Open an [issue](https://github.com/soorajacontec/ravam/issues). For bugs, include:
- the platform and browser, or the desktop app and its version,
- the sound, preset or setting involved,
- what you expected and what happened.

## Running it locally

**Web app.** Serve the repo root over HTTP (the service worker needs it), then open the URL:

```bash
python3 -m http.server 8000
```

**Desktop app.** Needs Node.js 18+:

```bash
npm install
npm start
```

Build instructions for each platform are in the [README](README.md#desktop-builds-electron).

## Where things live

| Path | Purpose |
|---|---|
| `index.html` | The whole web app: UI, styles and audio engine. Served by GitHub Pages. |
| `sw.js` | Service worker (offline cache). |
| `manifest.webmanifest`, `icons/` | PWA metadata and icons. |
| `app/` | What the Electron app loads. `app/main.js` is the Electron entry point. |
| `docs/` | README images. |

## Keep the two copies in sync

`app/index.html`, `app/manifest.webmanifest` and `app/icons/` are copies of the files in the repo root. After editing a root file, copy it over:

```bash
cp index.html manifest.webmanifest app/
cp -r icons/. app/icons/
```

Pull requests that change only one copy will be asked to update the other.

## After changing the web app

Bump `VERSION` in `sw.js` (for example `ravam-v31` to `ravam-v32`). Without it, installed copies keep serving the old cached version.

## Pull requests

1. Fork the repo and create a branch from `main`.
2. Keep each pull request to one change, and describe what it does and why.
3. Test in a browser, and in the desktop app if you touched `app/`. For audio changes, listen on headphones and check the volume is not much louder than the other sounds.
4. Add a line under `[Unreleased]` in [CHANGELOG.md](CHANGELOG.md).
5. Do not add audio files or runtime dependencies. All sound is synthesised with the Web Audio API.

By contributing, you agree that your contribution is licensed under the [MIT License](LICENSE).
