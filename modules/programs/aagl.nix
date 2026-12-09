{ inputs, pkgs-unstable, ... }:

let
  rawAagl = inputs.aagl.packages.${pkgs-unstable.stdenv.hostPlatform.system}.anime-games-launcher;

  wrappedAaglDesktop = pkgs-unstable.runCommand "anime-games-launcher-desktop-override" { } ''
    mkdir -p $out
    cp -r ${rawAagl}/* $out/
    chmod -R u+w $out/share/applications

    sed -i "s|^Exec=.*|Exec=env MANGOHUD=1 PROTON_ENABLE_WAYLAND=1 ${pkgs-unstable.gamemode}/bin/gamemoderun ${pkgs-unstable.mangohud}/bin/mangohud $out/bin/anime-games-launcher|" \
      $out/share/applications/anime-games-launcher.desktop
  '';
in
{
  imports = [
    inputs.aagl.nixosModules.default
  ];

  programs.anime-games-launcher = {
    enable = true;
    package = wrappedAaglDesktop;
  };
}
