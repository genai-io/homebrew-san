# Homebrew tap for san

- [san](https://github.com/genai-io/san) — Minimal overhead, maximum agent: a fast, open agent harness for the terminal.
- [san-desktop](https://github.com/genai-io/san-desktop) — A quiet, native home for San on macOS.

## Install

### CLI (`san`)

```bash
brew tap genai-io/san
brew install san
```

### Desktop App (`san-desktop`)

```bash
brew install --cask genai-io/san/san-desktop
```

## Upgrade

```bash
brew upgrade san
brew upgrade --cask san-desktop
```

**Do not use the built-in `san update` command with a Homebrew CLI install** — it overwrites the binary in place, which would clobber the Homebrew-managed copy inside the Cellar and break `brew upgrade` bookkeeping. If you ran it anyway, repair with `brew reinstall san`.

## How this tap is maintained

- `Formula/san.rb` is generated from `.github/scripts/san.rb.tmpl` by [sync-formula.yml](.github/workflows/sync-formula.yml) whenever [genai-io/san](https://github.com/genai-io/san) ships a new tag.
- `Casks/san-desktop.rb` is generated from `.github/scripts/san-desktop.rb.tmpl` by [sync-cask.yml](.github/workflows/sync-cask.yml) whenever [genai-io/san-desktop](https://github.com/genai-io/san-desktop) publishes a new release.

The whole flow is self-contained and needs no secrets.
