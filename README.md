# amboorg/homebrew-tap

Official [Homebrew](https://brew.sh) tap for native macOS apps by **amboorg**.

## Available Casks

| Cask | Status | Description |
| --- | --- | --- |
| [`seek`](Casks/seek.rb) | Available | [Seek](https://github.com/amboorg/seek-macos) — Native macOS Soulseek client in Swift with built-in vDSP spectrogram |
| [`tagcraft`](Casks/tagcraft.rb) | Available | [TagCraft](https://amboorg.github.io/TagCraft/) — Fast native batch audio tagger and HD cover art fetcher |
| `vault` | Planned | Vault — Native macOS audio library utility (coming soon) |

## Install

Install **Seek** in a single command (plus clearing quarantine until Apple Notarization is active):

```bash
brew install --cask amboorg/tap/seek
xattr -dr com.apple.quarantine /Applications/Seek.app
```

Install **TagCraft**:

```bash
brew install --cask amboorg/tap/tagcraft
xattr -dr com.apple.quarantine /Applications/TagCraft.app
```

Or add the tap first:

```bash
brew tap amboorg/tap
brew install --cask seek
xattr -dr com.apple.quarantine /Applications/Seek.app
```

> [!NOTE]
> Builds are currently ad-hoc signed (not yet Apple Notarized). Homebrew 5.0+ removed the `--no-quarantine` flag, so run `xattr -dr com.apple.quarantine /Applications/Seek.app` after installing (on Homebrew < 5.0 you can pass `--no-quarantine`).

## Update

```bash
brew update
brew upgrade --cask seek
```

## Uninstall

```bash
brew uninstall --cask seek
```

To also remove preferences, caches, application support files, and logs:

```bash
brew uninstall --cask --zap seek
```
