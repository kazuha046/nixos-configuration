{ inputs, pkgs, ... }:

{
  imports = [
    inputs.niri.homeModules.config
    inputs.noctalia.homeModules.default
    inputs.spicetify-nix.homeManagerModules.default
    inputs.dynamic-drpc-wayland.homeManagerModules.default
    inputs.nixcord.homeModules.nixcord
    inputs.handy.homeManagerModules.default
    inputs.kazuha-bot.homeManagerModules.default
    inputs.nvf.homeModules.default
    inputs.porthole.homeManagerModules.default
    inputs.pwsp.homeManagerModules.default

    ./modules/packages.nix
    ./modules/desktop.nix
    ./modules/environment.nix
    ./modules/xdg.nix
    ./modules/kdeconnect.nix
    ./modules/starship.nix
    ./modules/fish.nix
    ./modules/spicetify.nix
    ./modules/ddsw.nix
    ./modules/unity.nix
    ./modules/handy.nix
    ./modules/penpot.nix
    ./modules/open-webui.nix

    ./programs/vscode.nix
    ./programs/ghostty.nix
    ./programs/nixcord.nix
    ./programs/yazi.nix
    ./programs/mpv.nix
    ./programs/lsd.nix
    ./programs/fastfetch.nix
    ./programs/obs.nix
    ./programs/fzf.nix
    ./programs/easy-effects.nix
    ./programs/librewolf.nix
    ./programs/cordial.nix
    ./programs/bot.nix
    ./programs/porthole.nix
    ./programs/pwsp.nix

    ./dotfiles/noctalia/default.nix
    ./dotfiles/niri/default.nix
    ./dotfiles/nvim/default.nix
  ];

  home.username = "mrkir";
  home.homeDirectory = "/home/mrkir";

  home.stateVersion = "26.11";

  home.pointerCursor = {
    enable = true;

    name = "material_cursors";
    package = pkgs.material-cursors;
    size = 32;

    gtk.enable = true;
    x11.enable = true;
  };

  programs.home-manager.enable = true;
}
