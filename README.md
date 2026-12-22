# homebrew-sizium

Homebrew tap for [Sizium](https://github.com/pigeonposse/sizium) — get the actual size of any local or remote package.

## Installation

```bash
brew tap pigeonposse/sizium
brew install sizium
```

Or in a single command:

```bash
brew install pigeonposse/sizium/sizium
```

Supported platforms:

- macOS arm64 (`sizium-macos-arm64.zip`)
- macOS x64 (`sizium-macos-x64.zip`)

> Linuxbrew support is planned for the next release once the Linux release binaries are built with portable bytecode.

## Usage

```bash
sizium -i chalk
sizium -i react@18 --res json
sizium clippium,sizium
```

## Updating

```bash
brew update
brew upgrade sizium
```

## How it works

`Formula/sizium.rb` is updated automatically when a new release is published in
[pigeonposse/sizium](https://github.com/pigeonposse/sizium). The **Update formula**
workflow can also be triggered manually with a specific version:

```bash
gh workflow run update-formula.yml -f version=2.0.6
```

The update workflow prefers the `sizium-checksums.txt` asset published with the
release and falls back to downloading the archives and computing their `sha256`
if that file is not present.

## License

MIT
