{
  inputs,
  pkgs-unstable,
  lib,
  ...
}:

let
  agl-pkg = inputs.anime-games-launcher.packages.${pkgs-unstable.stdenv.hostPlatform.system}.default;

  agl-wrapped = pkgs-unstable.writeShellScriptBin "anime-games-launcher" ''
    cd "$HOME" || exit 1
    exec ${pkgs-unstable.gamemode}/bin/gamemoderun ${agl-pkg}/bin/anime-games-launcher "$@"
  '';
in
{
  imports = [
    inputs.anime-games-launcher.nixosModules.anime-games-launcher
  ];

  programs.anime-games-launcher.enable = true;

  environment.systemPackages = [
    (lib.hiPrio agl-wrapped)
  ];
}
