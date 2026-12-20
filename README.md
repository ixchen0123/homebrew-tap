# Glyvox for Homebrew

[Glyvox](https://glyvox.com/) is a free, open-source dictation and transcription app for Macs with Apple silicon and macOS 15 or later.

```sh
brew install --cask ixchen0123/tap/glyvox
```

This installs the official build, signed and notarized by Apple, and links the `glyvox` command. Command-line control stays off until you turn it on in **Settings → Command line and AI agents**.

Glyvox updates itself. To update through Homebrew instead:

```sh
brew upgrade --cask --greedy glyvox
```

To remove it:

```sh
brew uninstall --cask glyvox
```

Adding `--zap` also moves your Glyvox history, recordings, downloaded models and settings to the Trash.

A workflow checks for new releases every six hours. It installs each one on a clean Mac and verifies its signature before updating this tap.

Problems and questions: [Glyvox issues](https://github.com/ixchen0123/glyvox/issues).
