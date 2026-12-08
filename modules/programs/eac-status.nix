{ pkgs, ... }:

let
  eac-status-src = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/CachyOS/CachyOS-Settings/master/usr/bin/eac-status";
    hash = "sha256-Le1O7uu0VkMkOzCEA3BjjPuG+LAoNa8uHxaYX5R/B+M=";
  };

  eac-status = pkgs.writeShellApplication {
    name = "eac-status";

    runtimeInputs = with pkgs; [
      sbctl
      sbsigntool
      tpm2-tools
    ];

    text = builtins.readFile eac-status-src;
  };
in
{
  environment.systemPackages = [
    eac-status
  ];

  systemd.tmpfiles.rules = [
    "L+ /bin/eac-status - - - - ${eac-status}/bin/eac-status"
  ];
}
