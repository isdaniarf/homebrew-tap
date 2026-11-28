# isdaniarf/homebrew-tap

A Homebrew tap for my macOS applications.

## Kafkamitter

Kafkamitter is a native Kafka client for macOS. It browses topics, consumes and produces messages, and reads consumer group offsets. The source lives at https://github.com/isdaniarf/kafkamitter.

```sh
brew tap isdaniarf/tap
brew install --cask kafkamitter
```

The cask clears the macOS quarantine flag after it installs the app. Without that step Gatekeeper would block the app, because it carries an ad-hoc signature and is not notarized.
To update:

```sh
brew update
brew upgrade --cask kafkamitter
```

To remove the app and its settings:

```sh
brew uninstall --zap --cask kafkamitter
```

Kafkamitter needs an Apple Silicon Mac and macOS 13 or later.

## Heimlich

Heimlich is a minimalist macOS database client for MongoDB and PostgreSQL. The source is at https://github.com/isdaniarf/heimlich.

```sh
brew tap isdaniarf/tap
brew install --cask heimlich
```

The cask removes the macOS quarantine flag after it installs the app. The app has an ad hoc signature and no notarization, so Gatekeeper blocks the app while the flag is present.

Update the app:

```sh
brew update
brew upgrade --cask heimlich
```

Remove the app and its data folder:

```sh
brew uninstall --zap --cask heimlich
```

The passwords stay in the macOS Keychain. Heimlich needs an Apple silicon Mac and macOS 13 or later.
