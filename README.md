# Homebrew tap for yatt

Install [yatt](https://panichappens.github.io/yet-another-tiny-terminal/) on an Apple silicon Mac running macOS 14.2 or later.

```sh
brew install --cask panichappens/tap/yatt
```

The cask links the bundled CLI. Run `yatt .` to open a project, `yatt --ports` to inspect local listeners or `yatt --help` for all options.

If you already installed yatt from a DMG, you can keep using its built-in updater. Avoid installing two copies.

The current build uses an ad hoc signature and has no Apple notarization. macOS may block the first launch. Review [Apple’s instructions](https://support.apple.com/102445) and the [yatt installation guide](https://github.com/panichappens/yet-another-tiny-terminal#install).

## Updates

The cask downloads the official arm64 DMG from [GitHub Releases](https://github.com/panichappens/yet-another-tiny-terminal/releases). Use **yatt → Check for Updates…** or explicitly upgrade with Homebrew after finishing your commands and quitting yatt.

```sh
brew update
brew upgrade --cask panichappens/tap/yatt
```

To remove the Homebrew installation and keep your workspace settings, run `brew uninstall --cask panichappens/tap/yatt`.

## Maintenance

[Sync yatt cask](https://github.com/panichappens/homebrew-tap/actions/workflows/update.yml) checks the latest stable release hourly and can be run manually. It verifies the SHA-256, the Sparkle feed signature and the DMG signature against the pinned public key before updating the cask. It rejects downgrades and changes to an existing version’s checksum. Signing key rotation and changes to platform requirements need a manual review.

[MIT License](LICENSE)
