{ config, pkgs, ... }:

{
  home.file.".local/bin/run-posting" = {
    source = ./run-posting;
  };

  home.file.".local/bin/gb" = {
    source = ./gb;
  };

  home.file.".local/bin/gbc" = {
    source = ./gbc;
  };

  home.file.".local/bin/gbd" = {
    source = ./gbd;
  };

  home.file.".local/bin/gbl" = {
    source = ./gbl;
  };

  home.file.".local/bin/gbp" = {
    source = ./gbp;
  };

  home.file.".local/bin/gbt" = {
    source = ./gbt;
  };

  home.file.".local/bin/gp" = {
    source = ./gp;
  };

  home.file.".local/bin/zip-current" = {
    source = ./zip-current;
  };

  home.file.".local/bin/i3-session" = {
    source = ./i3-session;
  };

  home.file.".local/bin/random-wallpaper" = {
    source = ./random-wallpaper;
  };
}
