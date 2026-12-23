{ config, pkgs, ... }:

{
  home.file.".ideavimrc" = {
    source = ./.ideavimrc;
  };

  home.file.".xxkbrc" = {
    source = ./.xxkbrc;
  };

  home.file.".gdu.yaml" = {
    source = ./.gdu.yaml;
  };

  home.file.".config/X11/session.sh" = {
    source = ./X11/session.sh;
  };

  home.file.".xinitrc" = {
    source = ./X11/.xinitrc;
  };

  home.file.".Xresources" = {
    source = ./X11/.Xresources;
  };

  home.file.".icons" = {
    source = ./icons;
    recursive = true;
  };

  home.file.".config/zathura" = {
    source = ./zathura;
    recursive = true;
  };

  home.file.".config/dunst" = {
    source = ./dunst;
    recursive = true;
  };

  home.file.".config/i3" = {
    source = ./i3;
    recursive = true;
  };

  home.file.".config/regolith3/picom" = {
    source = ./picom;
    recursive = true;
  };

  home.file.".config/picom.conf" = {
    source = ./picom/config;
  };

  home.file.".config/flameshot" = {
    source = ./flameshot;
    recursive = true;
  };

  home.file.".config/Kvantum" = {
    source = ./Kvantum;
    recursive = true;
  };

  home.file.".themes" = {
    source = ./gtk/.themes;
    recursive = true;
  };

  home.file.".config/gtk-3.0" = {
    source = ./gtk/gtk-3.0;
    recursive = true;
  };

  home.file.".config/gtk-4.0" = {
    source = ./gtk/gtk-4.0;
    recursive = true;
  };

  home.file.".config/udiskie/config.yml" = {
    source = ./udiskie.yml;
  };

  home.file.".config/posting/config.yaml" = {
    source = ./posting/config.yaml;
  };

  home.file.".config/alacritty/alacritty.toml" = {
    source = ./alacritty.toml;
  };

  home.file.".config/regolith3/i3xrocks" = {
    source = ./i3xrocks;
    recursive = true;
  };

  home.file.".config/i3blocks" = {
    source = ./i3blocks;
    recursive = true;
  };

  home.file.".config/rofi" = {
    source = ./rofi;
    recursive = true;
  };

  home.file.".config/pipewire/pipewire.conf.d" = {
    source = ./pipewire;
    recursive = true;
  };

  home.file.".config/fish/functions" = {
    source = ./fish/functions;
    recursive = true;
  };

  home.file.".config/nvim" = {
    source = ./neovim;
    recursive = true;
  };

  home.file.".config/nix" = {
    source = ./nix;
    recursive = true;
  };

  home.file.".config/ghostty" = {
    source = ./ghostty;
    recursive = true;
  };

  home.file.".config/yazi" = {
    source = ./yazi;
    recursive = true;
  };

  home.file.".config/nvimpager" = {
    source = ./nvimpager;
    recursive = true;
  };
}
