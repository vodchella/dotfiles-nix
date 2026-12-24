My nix-dotfiles
===========

Installation
-------------
* Make sure that you are not the `root` user and that the environment variables `$USER` and `$HOME` are correctly set
* Install everything needed and apply the configs: `curl -sL https://raw.githubusercontent.com/vodchella/dotfiles-nix/refs/heads/master/install.sh | bash`
  - Repo will be cloned to the `~/.config/home-manager`
* Go to the clonned repo and set up the SSH keys using the `./setup-ssh-keys.sh`
* Change the repo protocol after the `github` ssh-key has been set up: `git remote set-url origin git@github.com:vodchella/dotfiles-nix.git`
* Set up environment variables if needed in the `~/.config/fish/conf.d/00-env.fish`:
  - `set -gx RUN_TMUX_ON_FISH_STARTUP 1` -- to run `Tmux` on `Fish` startup

Configuration layout
-------------
* `configs/home/` mirrors the home directory. Its contents are managed automatically by Home Manager; directories are linked recursively.
* Add new user configuration files under their intended paths (for example, `configs/home/.config/btop/btop.conf`).
* Put executable scripts in `scripts/bin/` (`chmod +x`); Home Manager links the entire directory recursively into `~/.local/bin/`.
* `configs/home/.config/picom.conf` links to `regolith3/picom/config` so both Picom configurations share one source.
* Program configuration is kept in native formats under `configs/home/`. The package list and plugin installation are in `programs/all.nix`.
* Fish uses native `config.fish` and `aliases.fish`; shared Home Manager session variables are imported through a generated Fish-compatible script.
* Ranger remains optional; its inactive configuration is in `configs/ranger/`.
* Other files under `configs/` are not deployed by `configs/all.nix`. They may be used by other modules or installed manually.

Resources
-------------
* https://www.nixhub.io
* https://search.nixos.org/packages
* https://github.com/nix-community/home-manager/tree/master/modules/programs
