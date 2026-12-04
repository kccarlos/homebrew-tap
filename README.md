# Homebrew tap for kccarlos

Free, open-source apps by [kccarlos](https://github.com/kccarlos), installable with Homebrew.

| App | What it does | Install |
| --- | --- | --- |
| [KVoice](https://github.com/kccarlos/kvoice) | Hold a shortcut, speak, and get finished text in any Mac app, transcribed on your Mac, with optional AI actions to polish, summarize or translate. | `brew install --cask kccarlos/tap/kvoice` |
| [GitContext](https://github.com/kccarlos/gitcontext) | Package Git diffs and code into LLM-ready context, fully offline. | `brew install --cask kccarlos/tap/gitcontext` |
| [sheepdog](https://github.com/kccarlos/herdr-sheepdog) | Manage coding agents running in herdr by voice, away from the screen. | `brew install kccarlos/tap/sheepdog` |
| [Sheepdog.app](https://github.com/kccarlos/herdr-sheepdog) | The Mac menu-bar app for talking to sheepdog. | `brew install --cask kccarlos/tap/sheepdog-app` |
| [Olanzi Open](https://github.com/kccarlos/olanzi) | Menu-bar driver and visual keymap editor for the Ulanzi Vibe Key (AU05). | `brew install --cask kccarlos/tap/olanzi-open` |

Each cask and formula is updated automatically when its app publishes a new release, and
installs the same build as that app's GitHub Releases page.

## KVoice

```sh
brew install --cask kccarlos/tap/kvoice
```

Requires a Mac with Apple silicon and macOS 15 or later.
Issues belong in the [KVoice repository](https://github.com/kccarlos/kvoice/issues).

## GitContext

```sh
brew install --cask kccarlos/tap/gitcontext
```

The macOS build is a universal app. GitContext also runs on the web at
[kccarlos.github.io/gitcontext](https://kccarlos.github.io/gitcontext/), and has Windows and Linux builds (`.msi`/`.exe`,
`.deb`, `.rpm`, `.AppImage`) on its
[GitHub Releases](https://github.com/kccarlos/gitcontext/releases/latest) page. These casks
are for macOS only, so Windows and Linux users should download from there.
Issues belong in the [GitContext repository](https://github.com/kccarlos/gitcontext/issues).

## sheepdog

```sh
brew install kccarlos/tap/sheepdog
sheepdog setup          # keys, checks and start at login
```

[sheepdog](https://github.com/kccarlos/herdr-sheepdog) is a command-line tool, so it is a
formula rather than a cask: no `--cask`. It supervises the coding agents you run in
[herdr](https://github.com/herdrdev/herdr), by voice. Available for Apple silicon Macs and
x86_64 Linux.

You can also install it as a herdr plugin, which needs herdr 0.9.4 or newer:

```sh
herdr plugin install kccarlos/herdr-sheepdog
```

The iPhone companion app is in [TestFlight](https://testflight.apple.com/join/bjCaFYgK).
Issues belong in the [sheepdog repository](https://github.com/kccarlos/herdr-sheepdog/issues).

## Olanzi Open

```sh
brew install --cask kccarlos/tap/olanzi-open
```

[Olanzi Open](https://github.com/kccarlos/olanzi) is a native macOS driver for the Ulanzi
Vibe Key (AU05): remap its three keys and knob, jump to apps, record macros, and see the
device's status and battery in the menu bar. It is a community fork of
[MrCroxx/olanzi](https://github.com/MrCroxx/olanzi) (MIT) and is not affiliated with Ulanzi.

Requires a Mac with Apple silicon, macOS 14 or later, and the Vibe Key's USB receiver. On
first launch, enable **Input Monitoring** and **Accessibility** for Olanzi Open, and quit
Ulanzi Studio so the two don't compete for the device.
Issues belong in the [Olanzi Open repository](https://github.com/kccarlos/olanzi/issues).

## Update and remove

```sh
# KVoice, GitContext and Olanzi Open (casks)
brew upgrade --cask kvoice                  # update (or: gitcontext, olanzi-open)
brew uninstall --cask kvoice                # remove the app
brew uninstall --zap --cask kvoice          # also remove its settings and data

# sheepdog (formula)
brew upgrade sheepdog
brew uninstall sheepdog
```
