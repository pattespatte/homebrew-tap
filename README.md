# Pattespatte Tap

Homebrew tap for [TextEncoder](https://github.com/pattespatte/textencoder), a small macOS app that converts text files between common character encodings.

## How do I install this cask?

```
brew tap pattespatte/tap
brew install --cask textencoder
```

You can also run `brew tap pattespatte/tap` and then install by name, or in a `brew bundle` `Brewfile`:

```ruby
tap "pattespatte/tap"
cask "textencoder"
```

## Upgrading

```
brew upgrade --cask textencoder
```

The cask is bumped manually after each TextEncoder release on GitHub, using `scripts/update-tap.sh` in the [app repository](https://github.com/pattespatte/textencoder) — there is no automation in this tap.

## Notes

- TextEncoder is ad-hoc signed and not notarised (notarisation requires an Apple Developer Program membership). Homebrew installs casks without the macOS quarantine flag, so `brew install --cask textencoder` has no Gatekeeper prompt on first launch. Manually downloaded copies do get the flag; the app README describes the one-time fallback (System Settings → Privacy & Security → Open Anyway, or `xattr -cr`).
- Requires macOS 14 or later.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

## License

[MIT](LICENSE)
