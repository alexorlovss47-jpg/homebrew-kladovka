# homebrew-kladovka

Homebrew tap for [Kladovka](https://github.com/alexorlovss47-jpg/kladovka) — a native macOS file manager with real byte-level copy progress.

## Install

```bash
brew install --cask alexorlovss47-jpg/kladovka/kladovka
```

One command: it taps this repository, downloads the DMG, and puts Kladovka in
`/Applications`. The app opens on first launch with no Gatekeeper prompt —
Homebrew marks the app as user-approved during install.

If Homebrew asks you to trust the tap, accept it or run:

```bash
brew trust alexorlovss47-jpg/kladovka
```

## Upgrade

```bash
brew upgrade --cask kladovka
```

## Uninstall

```bash
brew uninstall --cask kladovka
```

To remove preferences and application data as well:

```bash
brew uninstall --zap --cask kladovka
```

## Note on code signing

Kladovka is ad-hoc signed and **not notarized** by Apple (notarization requires a
paid Apple Developer account). Installing through Homebrew avoids the Gatekeeper
prompt, because Homebrew clears the quarantine flag as part of a cask install.

If you install the DMG by hand instead, macOS will refuse to open it. In that
case right-click → **Open** → **Open**, or run:

```bash
xattr -dr com.apple.quarantine /Applications/Kladovka.app
```

## Requirements

- macOS 11 Big Sur or later
- Universal build: runs natively on Apple Silicon and Intel

## Updating this tap

When a new release is published, update `version` and `sha256` in
`Casks/kladovka.rb`:

```bash
VERSION=<new version>
curl -sL -o klad.dmg \
  "https://github.com/alexorlovss47-jpg/kladovka/releases/download/v${VERSION}/Kladovka_${VERSION}_universal.dmg"
shasum -a 256 klad.dmg
```

Then commit and push. Homebrew picks it up on the user's next `brew update`.

## License

The cask definition is MIT, same as the application.
