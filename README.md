# Sapira Media Player — Homebrew Tap

Independent Sapira distribution for macOS. After the verified cask has been published:

```sh
brew install --cask ValentinBorsan/sapira/sapira-media-player
```

To update an existing installation:

```sh
brew update && brew upgrade --cask sapira-media-player
```

The cask pins separate SHA-256 hashes for Apple Silicon and Intel DMGs. Sapira is currently ad-hoc signed, not Apple-notarized. Gatekeeper may reject it; this tap does not circumvent macOS protections. See https://sapiraplayer.com/ for supported installation options.
