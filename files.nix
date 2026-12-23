{ config, pkgs, ... }:

let
  fishSessionVars = pkgs.runCommandLocal "hm-session-vars.fish" { } ''
    {
      echo 'function setup_hm_session_vars'
      ${pkgs.buildPackages.babelfish}/bin/babelfish \
        < ${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh
      echo 'end'
      echo 'setup_hm_session_vars'
    } > "$out"
  '';
in
{
  # Import Home Manager's shared session variables before native config.fish.
  xdg.configFile."fish/conf.d/00-hm-session-vars.fish".source = fishSessionVars;

  home.activation.emptySshKeys = /*bash*/ ''
    mkdir -p ~/.ssh
    chmod 700 ~/.ssh

    if [ ! -f ~/.ssh/github ]; then
      touch ~/.ssh/github
      chmod 600 ~/.ssh/github
    fi

    if [ ! -f ~/.ssh/vpn-srv ]; then
      touch ~/.ssh/vpn-srv
      chmod 600 ~/.ssh/vpn-srv
    fi
  '';
}
