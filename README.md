# Meeting Helper Homebrew tap

Install Meeting Helper (the self-contained macOS app) via Homebrew:

```sh
brew tap tech4vision/meeting-helper
brew install --cask meeting-helper
```

Recent Homebrew versions guard casks from third-party taps. If you see
"Refusing to load cask ... from untrusted tap", trust it once:

```sh
brew trust tech4vision/meeting-helper
```

Upgrade to the latest release:

```sh
brew upgrade --cask meeting-helper
```

Uninstall (keeps your config and recordings):

```sh
brew uninstall --cask meeting-helper
```

Uninstall and remove all local data:

```sh
brew uninstall --zap --cask meeting-helper
```

The cask installs the notarized, Developer-ID-signed self-contained app from the
latest [release](https://github.com/tech4vision/meeting-helper/releases). The
`update-cask` workflow keeps the cask pointed at the newest release
automatically.
