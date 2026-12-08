{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  ...
}:

let
  limineWallpaper =
    pkgs.runCommand "limine-wallpaper.png"
      {
        nativeBuildInputs = [ pkgs.imagemagick ];
      }
      ''
        magick ${../../assets/wallpapers/wallpaper-1080p.png} \
          -resize 2560x1440^ \
          -gravity center \
          -extent 2560x1440 \
          -blur 0x8 \
          -fill '#15121880' \
          -colorize 35 \
          $out
      '';
in
{
  boot = {
    consoleLogLevel = 0;

    kernelPackages = pkgs-unstable.linuxPackages_latest;
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
    ];

    extraModulePackages = lib.optionals (config.boot.kernelPackages ? v4l2loopback) [
      config.boot.kernelPackages.v4l2loopback
    ];

    extraModprobeConfig = lib.optionalString (config.boot.kernelPackages ? v4l2loopback) ''
      options v4l2loopback devices=1 video_nr=1 card_label="OBS Virtual Camera" exclusive_caps=1
    '';

    kernelModules = lib.optionals (config.boot.kernelPackages ? v4l2loopback) [ "v4l2loopback" ] ++ [
      "nct6775"
      "k10temp"
      "i2c-dev"
      "i2c-piix4"
    ];

    plymouth = {
      enable = true;

      theme = "mac-style";
      themePackages = [ pkgs.mac-style-plymouth ];
    };

    loader = {
      efi.canTouchEfiVariables = true;

      timeout = 3;

      limine = {
        enable = true;
        enableEditor = false;

        maxGenerations = 10;
        resolution = "2560x1440x32";

        style = {
          wallpapers = [ limineWallpaper ];
          wallpaperStyle = "stretched";
          backdrop = "151218";

          interface = {
            resolution = "2560x1440";
            branding = "NixOS  |  Kazuha046";
            brandingColor = "D2BCFD";
            helpColor = "CDC2DB";
            helpColorBright = "D2BCFD";
          };

          graphicalTerminal = {
            foreground = "E7E0E8";
            background = "FF151218";
            brightForeground = "EADDFF";
            brightBackground = "FF1D1B20";

            palette = "151218;FFB4AB;CDC2DB;4F3D74;5F3F9D;D2BCFD;CDC2DB;E7E0E8";
            brightPalette = "49454E;FFDAD6;EADDFF;643B46;7B61B5;EADDFF;D2BCDB;FFFFFF";
          };
        };
      };
    };
  };
}
