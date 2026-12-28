# Sharbh Homebrew Tap

* **Author:** Sarvex Jatasra (`@sarvex`)
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

This repository hosts official Homebrew formulae and casks for [Sharbh](https://github.com/Tantrh/sharbh), [Shulni](https://github.com/Tantrh/shulni), [Prangri](https://github.com/Tantrh/prangri), [Mandrh](https://github.com/Tantrh/mandrh), [Gateway](https://github.com/Tantrh/gateway), [Hub](https://github.com/Tantrh/hub), and [CageBench](https://github.com/Tantrh/cagebench).

## Install

Add the tap:

```sh
brew tap Tantrh/tap
```

Install the Sharbh CLI and TUI (stable channel):

```sh
brew install Tantrh/tap/sharbh
```

Install the Sharbh CLI and TUI (alpha channel):

```sh
brew install Tantrh/tap/sharbh-alpha
```

Install the Apache-2.0 SVG and mobile icon pack:

```sh
brew install Tantrh/tap/sharbh-icons
```

Install the Shulni compiler, LSP, and C11 bridge:

```sh
brew install Tantrh/tap/shulni
```

Install the Prangri GUI toolkit, SBC renderer, and C11 headers:

```sh
brew install Tantrh/tap/prangri
```

Install the Prangri alpha channel:

```sh
brew install Tantrh/tap/prangri-alpha
```

Install the Mandrh Agentic OS lifecycle CLI (stable channel):

```sh
brew install Tantrh/tap/mandrh
```

Install the Mandrh alpha channel:

```sh
brew install Tantrh/tap/mandrh-alpha
```

Install the Sharbh Gateway CLI:

```sh
brew install Tantrh/tap/srx-gateway
```

Install the Sharbh Hub catalog tool (stable channel):

```sh
brew install Tantrh/tap/srx-hub
```

Install the Sharbh Hub catalog tool (alpha channel):

```sh
brew install Tantrh/tap/srx-hub-alpha
```

Install the CageBench benchmark CLI (stable channel):

```sh
brew install Tantrh/tap/cagebench
```

Install the CageBench alpha channel:

```sh
brew install Tantrh/tap/cagebench-alpha
```

Install the macOS Desktop app (stable channel):

```sh
brew install --cask Tantrh/tap/sharbh
```

Install the macOS Desktop app (alpha channel):

```sh
brew install --cask Tantrh/tap/sharbh-alpha
```

Install the Sharbh Nerd Font family:

```sh
brew install --cask Tantrh/tap/font-sharbh-nerd-font
```

## Verify Releases

Each GitHub release includes `SHA256SUMS`, `SHA256SUMS.sig`, and GitHub build-provenance attestations.

Verify the checksum signature with OpenSSH and `.srx/allowed_signers` from `Tantrh/sharbh`. Use principal `sarvex@sharbh`, `sarvex@shulni`, `sarvex@prangri`, `sarvex@mandrh`, `sarvex@gateway`, `sarvex@hub`, or `sarvex@cagebench`:

```sh
ssh-keygen -Y verify -f allowed_signers -I sarvex@sharbh -n file -s SHA256SUMS.sig < SHA256SUMS
```

Verify the GitHub SLSA provenance attestation:

```sh
gh attestation verify <file> --owner Tantrh
```

## Unsigned macOS Bundles

Pre-GA macOS Desktop bundles do not carry an Apple Developer ID signature or notarization yet.

If macOS Gatekeeper blocks the first launch of `Sharbh.app`, remove the quarantine attribute after you verify `SHA256SUMS.sig`:

```sh
xattr -dr com.apple.quarantine /Applications/Sharbh.app
```

## Maintainer Sync

Run the pure-Rust sync command from `Tantrh/sharbh` after each release:

```sh
cargo xtask release publish-taps --repo <sharbh|shulni|prangri|mandrh|gateway|hub|cagebench> --tag <v...>
```

## License

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
