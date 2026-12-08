{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;

    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };

      Policy = {
        AutoEnable = true;
      };
    };
  };

  services.dbus.enable = true;
  services.blueman.enable = true;

  boot.extraModprobeConfig = ''
    options btusb enable_autosuspend=0
  '';
}
