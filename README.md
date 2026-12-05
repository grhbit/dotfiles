***Managed by chezmoi***

OS: macOS, Arch Linux, Windows 11

# Prerequisites

Compilers and language runtimes are not required for the default installation.

## macOS / Linux

- Git
- curl (or wget)
- zsh
- UTF-8 locale

### Arch Linux

```sh
sudo pacman -S --needed git curl zsh ca-certificates
```

### macOS

If Git is unavailable, install the Xcode Command Line Tools:

```sh
xcode-select --install
```

### Locale

Verify that the current locale uses UTF-8:

```sh
locale charmap
```

## Windows

- Git
- PowerShell 7+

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

git clone https://github.com/grhbit/dotfiles.git "${XDG_DATA_HOME:?}/chezmoi" &&
  cd "${XDG_DATA_HOME}/chezmoi" &&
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

# Post-installation

Install the tools defined in the mise configuration:

```sh
mise install
```

## macOS / Linux

Start a new Zsh login shell:

```sh
exec zsh -l
```

## Windows

Open a new PowerShell session.

# Local Configuration

Machine-specific configuration can be added using the following files.

All paths are relative to `XDG_CONFIG_HOME`.

| File | Description |
|---|---|
| `zsh/path.local.zsh` | Additional path configuration |
| `zsh/pre.local.zsh` | Configuration before Zim initialization |
| `zsh/post.local.zsh` | Configuration after Zim initialization |
| `mise/config.local.toml` | Additional tools and language runtimes |

## Development Runtimes

Language runtimes are intentionally excluded from the shared mise configuration.

Use project-specific configuration or `mise/config.local.toml` to install runtimes as needed.

Node.js and Python runtimes can also be managed by pnpm and uv, respectively.

## Optional Tools

eza and navi are installed by default on Linux only.

On macOS, they can be installed separately using Homebrew or Cargo.

# Maintenance

## Update Dotfiles

```sh
chezmoi update --interactive && mise install
```

## Update Shared Tool Versions

Update the global mise tools and regenerate the lockfile:

```sh
mise upgrade --global && mise lock --global
```

Update the managed lockfile (macOS / Linux):

```sh
chezmoi re-add "${XDG_CONFIG_HOME:?}/mise/mise.lock"
```

Review the changes and ensure that no machine-specific
configuration is included:

```sh
cd "$(chezmoi source-path)" && git diff
```

If the changes are correct, commit and push the updated lockfile.## Remove Unused Zim Modules

```zsh
zimfw uninstall
```

# SSH Provisioning (Optional)

Public SSH keys registered on GitHub can be retrieved using:

```sh
curl -fsSL https://github.com/grhbit.keys
```

Review the keys before adding them to `authorized_keys`.

# TODO

- Set up age.
- Separate headless and desktop configurations.
- Improve Windows support.
