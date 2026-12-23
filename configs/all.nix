{ ... }:

let
  root = ./home;
in
{
  home.file = builtins.mapAttrs
    (name: type: {
      source = root + "/${name}";
      recursive = type == "directory";
    })
    (builtins.readDir root);
}
