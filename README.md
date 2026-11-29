# Homebrew tap for RunRook

```bash
brew install --cask adineh55/tap/runrook
```

This installs the same signed and notarized RunRook that [runrook.app](https://runrook.app) and the
[releases page](https://github.com/Adineh55/RunRook/releases) offer, into Applications. macOS 14 or
later on Apple silicon.

- **Use the full name above.** Since Homebrew 6, a non-official tap must be trusted before Homebrew
  loads anything from it; installing by the full name trusts just this one cask. If you `brew tap`
  first and install by the short name, run `brew trust --cask adineh55/tap/runrook` before it.
- **Updates:** RunRook updates itself. You don't need `brew upgrade`; if you want it anyway, use
  `brew upgrade --cask --greedy runrook`.
- **The `runrook` command:** versions after 0.3.0 link `runrook` into Homebrew's bin folder
  (`runrook event`, `runrook doctor`, `runrook open`).
- **Already installed from the DMG?** Move RunRook to the Trash first (your data stays), then run the
  command above.
- **Uninstall:** `brew uninstall --cask runrook` removes the app and the `runrook` link and keeps your
  data. To remove the data too, use **Settings › Remove completely** in the app first: it also tells
  your other computers to remove their helpers.

## What this repository holds

Only the cask: one small file naming a release, its address and its SHA-256. Homebrew checks the
download against that hash before installing, and RunRook's releases can't be changed once published.
From 0.3.1 the cask also refuses to install an app that isn't signed by RunRook's Developer ID team
(Horizon Path SPC, B96DZZW55C), and a weekly check fails if the file was changed by hand.
The file is written by RunRook's release process whenever a release goes out; nobody edits it by hand.
RunRook's source is private.

## Privacy

Installing through Homebrew adds nothing to what RunRook sends: the app checks for updates and counts
a day's use anonymously exactly as it does when installed from the DMG (turn automatic update checks
off in Settings to stop both). [Homebrew itself](https://docs.brew.sh/Analytics) collects its own
anonymous install counts; `brew analytics off` turns that off.

## Security

Report a problem with this tap or with RunRook privately: see [SECURITY.md](SECURITY.md).
