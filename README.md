# matoi/homebrew-tap

Homebrew formulae maintained by matoi.

## chordis-bridge

Host OS IME synchronization helper for
[zmk-chord-input-system](https://github.com/matoi/zmk-chord-input-system)
(Chordis) on macOS:

```sh
brew install matoi/tap/chordis-bridge
```

This builds `chordis-bridge` from source locally and packages `ChordisBridge.app`
alongside the `chordis-bridge` CLI. Place `ChordisBridge.app` in `~/Applications`
(or `/Applications`) using one of the following methods, then launch it and
enable **Launch at Login** from the menu bar icon:

- **Finder Alias** (Spotlight & app icon support without duplicating files; fails loudly once `brew upgrade` removes the old keg instead of silently running a stale copy — recreate after `brew upgrade`):
  ```sh
  mkdir -p ~/Applications
  rm -rf ~/Applications/ChordisBridge.app
  osascript -e "tell application \"Finder\" to make alias file to posix file \"$(brew --prefix)/opt/chordis-bridge/ChordisBridge.app\" at posix file \"$HOME/Applications\" with properties {name:\"ChordisBridge.app\"}"
  ```
- **Copy** (best Spotlight & app icon integration; re-copy after `brew upgrade`, otherwise the stale copy keeps running unnoticed):
  ```sh
  mkdir -p ~/Applications
  rm -rf ~/Applications/ChordisBridge.app
  cp -R "$(brew --prefix)/opt/chordis-bridge/ChordisBridge.app" ~/Applications/
  ```
- **Symlink** (automatically follows `brew upgrade`, though Spotlight and app icon display may not work properly):
  ```sh
  mkdir -p ~/Applications
  ln -sfn "$(brew --prefix)/opt/chordis-bridge/ChordisBridge.app" ~/Applications/ChordisBridge.app
  ```

```sh
open ~/Applications/ChordisBridge.app
```

## Emacs Lookup

Install Lookup for Emacs together with EBLook and the EB Library:

```sh
brew install matoi/tap/emacs-lookup
```

The dependency chain is `emacs-lookup` -> `eblook` -> `eb`.

## view-file

Format-aware file viewer for terminals and macOS GUI sessions. Install it and
its runtime dependencies with:

```sh
brew install matoi/tap/view-file
```

## less-migemo

`less` built with PCRE2 regular expressions and C/Migemo search support
(`--migemo`).

It conflicts with Homebrew's `less` formula because both install a `less`
executable. Replace the core formula as follows:

```sh
brew uninstall less
brew install matoi/tap/less-migemo
```

To switch back:

```sh
brew uninstall less-migemo
brew install less
```

## lesspipe-plus

`lesspipe` with support for preserving explicitly configured executable paths
and restricting automatically discovered parser commands with
`LESSPIPE_ALLOWED_COMMANDS`.

It conflicts with Homebrew's `lesspipe` formula because both install the same
commands. Replace the core formula as follows:

```sh
brew uninstall lesspipe
brew install matoi/tap/lesspipe-plus
```

## lv-plus

`lv` with optional features including C/Migemo search.

The formula conflicts with Homebrew's `lv` formula because both install the
`lv` and `lgrep` commands. Replace the core formula with `lv-plus` as follows:

```sh
brew uninstall lv
brew install matoi/tap/lv-plus
```

To switch back:

```sh
brew uninstall lv-plus
brew install lv
```
