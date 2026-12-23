{ config, pkgs, ... }:
let
  configDir = builtins.toString ./.;
in
{
  imports = [
    ./files.nix
    ./fonts.nix
    ./configs/all.nix
    ./programs/all.nix
    ./scripts/all.nix
  ];

  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";
  home.stateVersion = "24.11";

  home.sessionVariables = {
    DOTFILES_CONFIG_DIR = configDir;
    FZF_DEFAULT_OPTS_FILE = "${config.home.homeDirectory}/.config/fzf/fzfrc";
    TMUX_TMPDIR = ''''${XDG_RUNTIME_DIR:-"/run/user/$(id -u)"}'';
    TZ = "Asia/Almaty";
    EDITOR = "nvim";
    PAGER = "nvimpager";
    GIT_PAGER = "nvimpager";
    MANPAGER = "nvim +Man!";
  };
}
