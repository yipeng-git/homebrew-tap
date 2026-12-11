# Paste It! — Official Homebrew Tap

Official [Homebrew](https://brew.sh) Tap for **[Paste It!](https://paste-it.app)** (`yipeng-git/paste-it`), a free, MIT-licensed, local-first clipboard manager for macOS 14+ with visual clipboard cards, Apple Vision screenshot OCR search, custom project folders, Paste Stack, plain-text paste, and an optional read-only local HTTP MCP server (`http://127.0.0.1:17321/mcp`).

## Install

```sh
brew install --cask yipeng-git/tap/paste-it
```

On Homebrew 7+, if prompted to trust the third-party tap first:

```sh
brew tap yipeng-git/tap
brew trust yipeng-git/tap
brew install --cask yipeng-git/tap/paste-it
```

## Upgrade & Uninstall

Paste It! checks for updates automatically in the background via Sparkle, or you can upgrade via Homebrew:

```sh
brew upgrade --cask yipeng-git/tap/paste-it
```

To uninstall the app while keeping your local clipboard database:

```sh
brew uninstall --cask paste-it
```

To uninstall and also remove local history (`~/Library/Application Support/PasteIt`) and preferences:

```sh
brew uninstall --zap --cask paste-it
```

## Build Integrity

- **Signed & Notarized**: Both Apple Silicon (`arm64`) and Universal (`arm64 + x86_64`) DMGs are Developer ID signed and notarized by Apple.
- **Source Repository**: [github.com/yipeng-git/paste-it](https://github.com/yipeng-git/paste-it)
- **Website**: [paste-it.app](https://paste-it.app)
- **License**: [MIT License](LICENSE)
