# Homebrew tap for PodBoost

[PodBoost](https://github.com/1985epma/podboost) is a native macOS companion app
for AirPods: battery levels, noise control, a system-wide equalizer with genre
presets, audio sharing across headphones of any brand and firmware checks.

## Install

```bash
brew tap 1985epma/podboost
brew trust 1985epma/podboost
brew install --cask podboost
```

`brew trust` is needed once: recent Homebrew versions only load casks from
third-party taps you have trusted.

**First launch:** PodBoost isn't notarized by Apple, so macOS blocks the first
open. Go to **System Settings › Privacy & Security** and click **Open Anyway**.

Requires macOS 14.2 or later on Apple Silicon.

## Update and uninstall

```bash
brew upgrade --cask podboost
brew uninstall --cask podboost          # keeps your settings
brew uninstall --cask --zap podboost    # also removes settings
```

## License

[MIT](LICENSE)
