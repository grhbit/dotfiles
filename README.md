***Managed by chezmoi***

OS: macOS, Arch Linux, Windows 11

# Prerequisites
- zsh
- curl
- pwsh (windows)

# Installation

## [chezmoi](https://www.chezmoi.io)

```shell
sh -c "$(curl -fsLS get.chezmoi.io/lb)" -- init \
  --promptString email="g.passcode@gmail.com" \
  --promptString name="Gwon Seonggwang" \
  --apply https://github.com/grhbit/dotfiles.git
```

# TODO
- Setup age
- Separate between headless and desktop environment.
- Support my windows computer.
