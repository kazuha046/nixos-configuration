{ pkgs-unstable, ... }:

{
  programs.steam = {
    enable = true;

    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;

    package = pkgs-unstable.steam.override {
      # Fucking bug
      extraEnv = {
        LD_LIBRARY_PATH = "/run/opengl-driver/lib:/run/opengl-driver-32/lib";
      };
    };

    extraCompatPackages = with pkgs-unstable; [
      proton-ge-bin
    ];
  };
}
