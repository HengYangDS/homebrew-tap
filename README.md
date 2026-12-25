# Homebrew Tap

Homebrew distribution for verified [HengYangDS](https://github.com/HengYangDS)
release artifacts.

## AIGW

Install AIGW with one fully qualified command:

```sh
brew install --cask HengYangDS/tap/aigw
```

Upgrade or remove the package through Homebrew:

```sh
brew upgrade --cask HengYangDS/tap/aigw
brew uninstall --cask HengYangDS/tap/aigw
```

Before removal, disable each enabled AIGW client adapter. Configuration and
credentials remain available for a later reinstall. See the
[AIGW project](https://github.com/HengYangDS/aigw-cli) for setup, verification,
and portable installation.

Recipes are generated from the corresponding release inventory. Versions,
architecture-specific download URLs and SHA-256 checksums must match published
artifacts; this repository does not rebuild or re-sign executables.

## Architecture Publisher

Install `archpub` with one fully qualified command:

```sh
brew install HengYangDS/tap/archpub
```

Upgrade or remove the package through Homebrew:

```sh
brew upgrade HengYangDS/tap/archpub
brew uninstall HengYangDS/tap/archpub
```

The formula installs the release archive for your machine: macOS on ARM64, or
Linux on ARM64 or x86-64. Homebrew refuses it on an Intel Mac, because no
release holds an archive for one. The archive carries its own Node.js and
Typst, so `archpub` needs only Git. Nothing is compiled, but the formula has no
bottle, so Homebrew asks for its usual developer tools before it installs: the
Xcode Command Line Tools on macOS, or a C compiler on Linux.

The formula's version, download URLs and SHA-256 checksums are those of the
release's `SHA256SUMS`; this repository does not rebuild or re-sign the archive.
See the
[Architecture Publisher project](https://github.com/HengYangDS/architecture-publisher)
for its other install channels and a first work.

## OpenAI Responses Proxy

Install the CLI and signed release kit with one fully qualified command:

```sh
brew install HengYangDS/tap/openai-responses-proxy-rust
```

The formula installs the executable and the signed release kit (archive,
platform manifest, `SHA256SUMS`, `SHA256SUMS.sig` and `allowed-signers`) for
your platform: macOS on ARM64, or Linux on x86-64. Homebrew refuses an Intel
Mac and an ARM64 Linux host, because no release holds an archive for either.

Homebrew does not register the supervised user service. After installing, run
the `install` command that Homebrew prints (also shown by
`brew info openai-responses-proxy-rust`); it verifies and activates the staged
release kit. Pass `--port PORT` on a first install to choose a listener port
other than 8792. Run that command again after each `brew upgrade`.

Upgrade or remove the package through Homebrew:

```sh
brew upgrade openai-responses-proxy-rust
brew uninstall openai-responses-proxy-rust
```

The formula's version, download URLs and SHA-256 checksums are those of the
release's `SHA256SUMS`; this repository does not rebuild or re-sign the release.
See the
[OpenAI Responses Proxy project](https://github.com/HengYangDS/openai-responses-proxy-rust)
for install details and a first run.
