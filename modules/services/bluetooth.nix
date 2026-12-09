{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.dbus.enable = true;
  services.blueman.enable = true;

  boot.extraModprobeConfig = ''
    options btusb enable_autosuspend=0
  '';
}
