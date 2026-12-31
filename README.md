# Pattespatte Tap

Homebrew tap for small macOS apps:

- [TextEncoder](https://github.com/pattespatte/textencoder) — converts text files between common character encodings
- [DocCompressor](https://github.com/pattespatte/DocCompressor) — shrinks DOCX, PPTX and XLSX files by compressing their embedded images

## How do I install these casks?

```
brew tap pattespatte/tap
brew install --cask textencoder
brew install --cask doccompressor
```

You can also run `brew tap pattespatte/tap` and then install by name, or in a `brew bundle` `Brewfile`:

```ruby
tap "pattespatte/tap"
cask "textencoder"
cask "doccompressor"
```

## Upgrading

```
brew upgrade --cask textencoder
brew upgrade --cask doccompressor
```

The casks are bumped manually after each release on GitHub, using `scripts/update-tap.sh` in the respective app repository — there is no automation in this tap.

## Notes

- Both apps are ad-hoc signed and not notarised (notarisation requires an Apple Developer Program membership). On recent macOS versions the quarantine flag can appear even on Homebrew-installed copies; run `xattr -cr /Applications/<App>.app` right after installing and before the first launch — launching with the flag set gets blocked by Gatekeeper, and the newest macOS versions can delete the app outright. Each app's README describes the manual-download fallback as well (System Settings → Privacy & Security → Open Anyway, or `xattr -cr`).
- DocCompressor depends on the tiny `pngquant` formula for much smaller PNGs; `brew install --cask doccompressor` installs it automatically. ImageMagick (`brew install imagemagick`) is an optional extra for smaller JPEGs.
- TextEncoder requires macOS 14 or later; DocCompressor requires macOS 13 or later.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

## License

[MIT](LICENSE)
