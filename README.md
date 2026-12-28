# amboorg/homebrew-tap

Official [Homebrew](https://brew.sh) tap for native macOS apps by **amboorg**.

## Available Casks

| Cask | Status | Description |
| --- | --- | --- |
| [`seek`](Casks/seek.rb) | Available | [Seek](https://github.com/amboorg/seek-macos) — Native macOS Soulseek client in Swift with built-in vDSP spectrogram |
| `vault` | Planned | Vault — Native macOS audio library utility (coming soon) |

## Install

Install **Seek** in a single command:

```bash
brew install --cask --no-quarantine amboorg/tap/seek
```

Or add the tap first:

```bash
brew tap amboorg/tap
brew install --cask --no-quarantine seek
```

> [!NOTE]
> Builds are currently ad-hoc signed (not yet Apple Notarized). If you installed without `--no-quarantine` and macOS shows a Gatekeeper warning on first launch, run:
> ```bash
> xattr -dr com.apple.quarantine /Applications/Seek.app
> ```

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
