{
  services.pwsp = {
    enable = true;
    daemon.enable = true;

    settings.daemon = {
      defaultMicVolume = 1.0;
      defaultMonitoringVolume = 0.3;
      hotkeyBackend = "Auto";
    };

    settings.gui = {
      preferredTheme = "System";
      scaleFactor = 1.0;
    };
  };
}
