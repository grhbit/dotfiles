***Managed by chezmoi***

OS: macOS, Arch Linux, Windows 11

# Prerequisites

- Git
- curl (or wget on macOS / Linux)
- zsh (macOS / Linux)
- PowerShell 7+ (Windows)

# Installation

## macOS / Linux

```sh
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export MISE_INSTALL_PATH="$HOME/.local/bin/mise"
export PATH="$HOME/.local/bin:$PATH"
unset MISE_VERSION

git clone https://github.com/grhbit/dotfiles.git "$XDG_DATA_HOME/chezmoi" &&
  cd "$XDG_DATA_HOME/chezmoi" &&
  ./bin/mise exec aqua:twpayne/chezmoi@latest -- chezmoi init --apply --source .
```

## Windows

```powershell
$env:XDG_CONFIG_HOME ??= "$HOME/.config"
$env:XDG_DATA_HOME ??= "$HOME/.local/share"
$env:XDG_CACHE_HOME ??= "$HOME/.cache"
$env:XDG_STATE_HOME ??= "$HOME/.local/state"
$env:MISE_INSTALL_PATH = "$HOME/.local/bin/mise.exe"
$env:PATH = "$HOME/.local/bin;$env:PATH"
Remove-Item Env:MISE_VERSION -ErrorAction SilentlyContinue

git clone https://github.com/grhbit/dotfiles.git "$env:XDG_DATA_HOME/chezmoi" &&
  cd "$env:XDG_DATA_HOME/chezmoi" &&
  ./bin/mise.cmd exec aqua:twpayne/chezmoi@latest -- chezmoi init --apply --source .
```

# TODO
- Setup age
- Separate between headless and desktop environment.
- Support my windows computer.
