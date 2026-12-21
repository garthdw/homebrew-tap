# homebrew-tap

Personal Homebrew tap for [garthdw](https://github.com/garthdw)'s CLI tools and macOS apps.

## Usage

```bash
brew tap garthdw/tap
brew install garthdw/tap/<name>
```

Or install directly without tapping first:

```bash
brew install garthdw/tap/<name>
```

## Formulas

Formulas in this tap are published automatically by [GoReleaser](https://goreleaser.com/) from each project's own release workflow. Don't edit files in `Formula/` by hand — they're regenerated on every release.

## Casks

| Cask | App |
| --- | --- |
| `launcher` | [Launcher](https://github.com/garthdw/launcher) |
| `benches` | [Benches](https://github.com/garthdw/benches) |

Each app's own release workflow writes its cask in `Casks/`, so don't edit those by hand either. The apps aren't notarized, so each cask clears the quarantine flag Homebrew sets after installing; otherwise Gatekeeper blocks the first launch.
