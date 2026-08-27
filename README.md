# VinceGuyMan Homebrew Tap

Official third-party Homebrew tap for [TimeDuck](https://github.com/VinceGuyMan/TimeDuck).

## Installation

```bash
brew tap VinceGuyMan/tap
brew install --cask timeduck
```

## Upgrade

```bash
brew upgrade --cask timeduck
```

## Uninstall

```bash
brew uninstall --cask timeduck
```

To also remove local preferences and saved timer state:

```bash
brew uninstall --zap --cask timeduck
```

## Security & Gatekeeper

TimeDuck is 100% open source, operates entirely offline, and contains zero tracking or telemetry.

This distribution is currently ad-hoc signed and not notarized with an Apple Developer ID while the project is early and validating community demand before paying for Apple Developer Program membership.

If macOS displays a warning on first launch (e.g. *"TimeDuck cannot be opened because Apple cannot check it for malicious software"*), you can allow it via either method:

1. **System Settings:** Open **System Settings → Privacy & Security**, scroll to the Security section, and click **Open Anyway**.
2. **Command Line:** Run the following command to remove the quarantine attribute from TimeDuck:
   ```bash
   xattr -d com.apple.quarantine /Applications/TimeDuck.app
   ```

If you prefer not to bypass Gatekeeper for prebuilt binaries, you can build directly from source using the [TimeDuck repository](https://github.com/VinceGuyMan/TimeDuck):

```bash
git clone https://github.com/VinceGuyMan/TimeDuck.git
cd TimeDuck
./build.sh --release
```

## Source Code & Issues

Canonical repository: [github.com/VinceGuyMan/TimeDuck](https://github.com/VinceGuyMan/TimeDuck)
