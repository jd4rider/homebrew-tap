# jd4rider Homebrew tap

Nova is a native programming language with an LLVM backend and a desktop IDE.

## Self-hosted CLI preview (Apple Silicon)

```sh
brew install jd4rider/tap/nova-preview
nova-preview --version
```

This installs [v0.3.0-preview.1](https://github.com/jd4rider/nova/releases/tag/v0.3.0-preview.1) separately from the older `nova` and `nova-studio` packages. It requires macOS 15 or newer and the Xcode Command Line Tools for native builds.

## Studio + language together

```sh
brew install --cask jd4rider/tap/nova-studio
```

The cask depends on `jd4rider/tap/nova`, so it installs the language and Studio together.

## Language only

```sh
brew install jd4rider/tap/nova
nova --version
```

Artifacts are unsigned macOS arm64 previews. See <https://github.com/jd4rider/nova/blob/main/INSTALL.md>.
