{ pkgs-unstable, ... }:

{
  users.users.mrkir = {
    isNormalUser = true;

    description = "Kirill";

    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
      "uinput"
      "input"
      "ydotool"
      "adbusers"
      "libvirtd"
      "kvm"
      "video"
      "gamemode"
      "i2c"
    ];

    shell = pkgs-unstable.fish;
  };

  programs.fish.enable = true;
}
