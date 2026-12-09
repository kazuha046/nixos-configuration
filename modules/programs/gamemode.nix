{ pkgs-unstable, ... }:

{
  programs.gamemode = {
    enable = true;
    enableRenice = true;

    package = pkgs-unstable.gamemode;
  };
}
