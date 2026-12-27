# Sharbh Homebrew Tap

* **Author:** Sarvex Jatasra (`@sarvex`)
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

This repository hosts official Homebrew formulae and casks for the Sharbh Trinity: [Sharbh](https://github.com/SharbhDev/sharbh), [Shulni](https://github.com/SharbhDev/shulni), and [Prangri](https://github.com/SharbhDev/prangri).

## Install

Add the tap:

```sh
brew tap SharbhDev/tap
```

Install the Sharbh CLI and TUI (stable channel):

```sh
brew install SharbhDev/tap/sharbh
```

Install the Sharbh CLI and TUI (alpha channel):

```sh
brew install SharbhDev/tap/sharbh-alpha
```

Install the Apache-2.0 SVG and mobile icon pack:

```sh
brew install SharbhDev/tap/sharbh-icons
```

Install the Shulni compiler, LSP, and C11 bridge:

```sh
brew install SharbhDev/tap/shulni
```

Install the Prangri GUI toolkit, SBC renderer, and C11 headers:

```sh
brew install SharbhDev/tap/prangri
```

Install the Prangri alpha channel:

```sh
brew install SharbhDev/tap/prangri-alpha
```

Install the macOS Desktop app (stable channel):

```sh
brew install --cask SharbhDev/tap/sharbh
```

Install the macOS Desktop app (alpha channel):

```sh
brew install --cask SharbhDev/tap/sharbh-alpha
```

Install the Sharbh Nerd Font family:

```sh
brew install --cask SharbhDev/tap/font-sharbh-nerd-font
```

## Verify Releases

Each GitHub release includes `SHA256SUMS`, `SHA256SUMS.sig`, and GitHub build-provenance attestations.

Verify the checksum signature with OpenSSH and `.srx/allowed_signers` from `SharbhDev/sharbh`. Use principal `sarvex@sharbh`, `sarvex@shulni`, or `sarvex@prangri`:

```sh
ssh-keygen -Y verify -f allowed_signers -I sarvex@sharbh -n file -s SHA256SUMS.sig < SHA256SUMS
```

Verify the GitHub SLSA provenance attestation:

```sh
gh attestation verify <file> --owner SharbhDev
```

## Unsigned macOS Bundles

Pre-GA macOS Desktop bundles do not carry an Apple Developer ID signature or notarization yet.

If macOS Gatekeeper blocks the first launch of `Sharbh.app`, remove the quarantine attribute after you verify `SHA256SUMS.sig`:

```sh
xattr -dr com.apple.quarantine /Applications/Sharbh.app
```

## Maintainer Sync

Run the pure-Rust sync command from `SharbhDev/sharbh` after each release:

```sh
cargo xtask release publish-taps --repo <sharbh|shulni|prangri> --tag <v...>
```

## License

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
