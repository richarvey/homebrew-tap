# Ric Harvey's Homebrew tap

## OmniMem

[OmniMem](https://omnimem.org/) is self-hosted semantic memory for AI agents, served over MCP. On an Apple silicon Mac running macOS 13.4 or newer:

```bash
brew install --cask richarvey/tap/omnimem
```

That installs the menu bar app and puts the `omnimem` command on your PATH. `brew upgrade` brings each new release.

Your memories live in `~/Library/Application Support/com.squarecows.OmniMem`, and uninstalling the cask leaves them there.

The cask is rewritten by OmniMem's release job, so a change made here is lost at the next release: it belongs in `scripts/homebrew-cask.py` in [OmniMem's repository](https://github.com/richarvey/OmniMem).
