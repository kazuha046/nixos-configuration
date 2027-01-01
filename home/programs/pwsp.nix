{
  services.pwsp = {
    enable = true;
    daemon.enable = true;

    settings.daemon = {
      defaultInputName = "easyeffects_source";
      defaultOutputName = "easyeffects_sink";
      defaultMicVolume = 1.0;
      defaultMonitoringVolume = 0.3;
      hotkeyBackend = "Evdev";
    };

    settings.gui = {
      preferredTheme = "System";
      scaleFactor = 1.0;
    };
  };
}
