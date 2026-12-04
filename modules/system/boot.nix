{
  pkgs,
  pkgs-unstable,
  config,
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
          -resize 1920x1080^ \
          -gravity center \
          -extent 1920x1080 \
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
      "nvidia_drm.modeset=1"
      "nvidia_drm.fbdev=1"
    ];

    extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
    extraModprobeConfig = ''
      options v4l2loopback devices=1 video_nr=1 card_label="OBS Virtual Camera" exclusive_caps=1
    '';

    kernelModules = [
      "tun"
      "v4l2loopback"
    ];

    initrd.kernelModules = [
      "amdgpu"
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
        resolution = "1920x1080x32";

        style = {
          wallpapers = [ limineWallpaper ];
          wallpaperStyle = "stretched";
          backdrop = "151218";

          interface = {
            resolution = "1920x1080";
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
