# Line Apps for Homebrew

[Line Apps](https://lineapps.vercel.app) are four small Mac apps for the menu bar and the notch, each
with one job. This tap installs them with [Homebrew](https://brew.sh).

| App | What it does | Cask |
| --- | --- | --- |
| **[Tuck](https://lineapps.vercel.app/tuck/)** | Windows, files, links and notes, kept in your Mac's notch | `millerroberts180/line-apps/tuck` |
| **[Pulse](https://lineapps.vercel.app/pulse/)** | Feel web pages through your trackpad, and give typing a nicer sound | `millerroberts180/line-apps/pulse` |
| **[Hum](https://lineapps.vercel.app/hum/)** | The song you're playing, as album art in a small floating player | `millerroberts180/line-apps/hum` |
| **[Glow](https://lineapps.vercel.app/glow/)** | Brightness, volume and each monitor's own settings, for every display | `millerroberts180/line-apps/glow-app` |

## Install

```sh
brew install --cask millerroberts180/line-apps/tuck
brew install --cask millerroberts180/line-apps/pulse
brew install --cask millerroberts180/line-apps/hum
brew install --cask millerroberts180/line-apps/glow-app
```

- **Use the full name**, with `millerroberts180/line-apps/` in front. Homebrew's own catalogue has
  different apps called `tuck` and `pulse`, and the short names install those. Glow's cask is
  `glow-app`, because Homebrew's `glow` is a Markdown reader.
- **The first time an app opens.** The apps aren't notarized by Apple yet, so macOS stops each one the
  first time. On macOS 15 and later, choose **Done**, then **Open Anyway** beside the app in System
  Settings › Privacy & Security. On macOS 14, Control-click the app in Applications and choose
  **Open**. After that it opens normally.

## Update and uninstall

The same commands work for each app; Tuck's are shown.

```sh
brew upgrade --cask millerroberts180/line-apps/tuck
brew uninstall --cask millerroberts180/line-apps/tuck          # the app only
brew uninstall --zap --cask millerroberts180/line-apps/tuck    # the app and everything it keeps
```

## Requirements

A Mac with macOS 14 or later, and macOS 15 for Hum. Tuck and Glow need Apple silicon; Pulse and Hum
also run on Intel.

## Where the downloads come from

Each cask downloads the same disk image or zip as the Line Apps site, from
`lineapps.vercel.app/downloads`, and checks it against the SHA-256 in the cask. The site also has the
Line Apps installer, which puts all four apps and the line in Applications at once.

## Licence

© 2026 Miller Roberts. All rights reserved.
