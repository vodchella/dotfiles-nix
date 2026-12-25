{ pkgs, ... }:

let
  tpmSrc = pkgs.fetchFromGitHub {
    owner = "tmux-plugins";
    repo = "tpm";
    rev = "99469c4a9b1ccf77fade25842dc7bafbc8ce9946";
    sha256 = "sha256-hW8mfwB8F9ZkTQ72WQp/1fy8KL1IIYMZBtZYIwZdMQc=";
  };
in
{
  home.packages = with pkgs; [
    checkstyle
    direnv
    fastfetch
    fd
    fontconfig
    fzf
    gcc
    gdu
    git
    htop
    neovim-remote
    nvimpager
    oh-my-posh
    openssh
    posting
    ripgrep
    rlwrap
    serpl
    tldr
    tmux
    unzip
    xclip
    xkblayout-state
    yazi
    zoxide
    zsh
    zsh-autosuggestions
    zsh-syntax-highlighting
  ];

  programs = {
    home-manager.enable = true;

    # Install Fish and keep package-derived completions. Use our native config.
    fish.enable = true;

    # Package wrapper: preserve vi and vim as executable aliases for Neovim.
    # The Neovim configuration itself lives in configs/home/.config/nvim.
    neovim = {
      enable = true;
      viAlias = true;
      vimAlias = true;
    };
  };

  # Do not generate config.fish: it is managed by configs/all.nix.
  xdg.configFile."fish/config.fish".enable = false;

  # Install the pinned plugin manager, not its configuration.
  xdg.configFile."tmux/plugins/tpm".source = tpmSrc;
}
