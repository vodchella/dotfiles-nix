# My Nix dotfiles

## Installation

* Make sure you are not running as `root` and that the `$USER` and `$HOME` environment variables are set correctly.
* Install the required software and apply the configuration:

  ```bash
  curl -sL https://raw.githubusercontent.com/vodchella/dotfiles-nix/refs/heads/master/install.sh | bash
  ```

  The repository will be cloned into `~/.config/home-manager`.

  **Note:** The installer removes any existing directory at that path before cloning. Back up any local changes or files you want to keep.
* Change to the cloned repository and set up the SSH keys by running `./setup-ssh-keys.sh`.
* Once the GitHub SSH key is set up, switch the repository's remote URL from HTTPS to SSH:

  ```bash
  git remote set-url origin git@github.com:vodchella/dotfiles-nix.git
  ```

## Shell-specific settings

The following optional settings enable automatic tmux startup for each shell independently.

### Fish

Add the following line to `~/.config/fish/conf.d/00-env.fish` (create the file if necessary):

```fish
set -gx RUN_TMUX_ON_FISH_STARTUP 1
```

### Zsh

Add the following line to `~/.config/zsh/local.zsh` (create the file if necessary):

```zsh
export RUN_TMUX_ON_ZSH_STARTUP=1
```

Zsh loads this file for machine-specific settings. Keep it outside the repository.

Both shells skip automatic tmux startup when already running inside tmux or when the `DISPLAY` environment variable is unset. To disable automatic startup, remove the relevant variable assignment or set its value to `0`, then restart the shell.

## Configuration layout

* `configs/home/` mirrors the home directory. Home Manager manages its contents automatically and links directories recursively.
* Add new user configuration files under the corresponding paths (for example, `configs/home/.config/btop/btop.conf`).
* Place executable scripts in `scripts/bin/` and make them executable with `chmod +x`. Home Manager links the entire directory recursively into `~/.local/bin/`.
* `configs/home/.config/picom.conf` is a symbolic link to `regolith3/picom/config`, so both picom configurations share a single source.
* Program configuration files use their native formats and are stored under `configs/home/`. Packages and plugin installation are defined in `programs/all.nix`.
* Fish uses native `config.fish` and `aliases.fish` files. Shared Home Manager session variables are imported through a generated Fish-compatible script.
* Zsh uses `~/.config/zsh/.zshrc`, with `~/.zshenv` setting the `ZDOTDIR` environment variable to keep the configuration under the XDG configuration directory.
* Ranger remains optional; its inactive configuration is stored in `configs/ranger/`.
* Other files under `configs/` are not deployed by `configs/all.nix`. They may be used by other modules or installed manually.

## Resources

* https://www.nixhub.io
* https://search.nixos.org/packages
* https://github.com/nix-community/home-manager/tree/master/modules/programs
