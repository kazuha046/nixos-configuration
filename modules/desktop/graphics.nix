{ config, pkgs-unstable, ... }:

{
  hardware.nvidia-container-toolkit = {
    enable = true;
    package = pkgs-unstable.nvidia-container-toolkit;
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;

    # Fucking bug
    extraPackages = [ pkgs-unstable.libglvnd ];
  };

  hardware.i2c.enable = true;

  services.xserver.videoDrivers = [ "nvidia" ];

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  hardware.nvidia = {
    modesetting.enable = true;

    powerManagement.enable = true;
    powerManagement.finegrained = false;

    open = true;
    nvidiaSettings = true;

    package =
      config.boot.kernelPackages.nvidiaPackages.latest
        or config.boot.kernelPackages.nvidiaPackages.stable;
  };
}
