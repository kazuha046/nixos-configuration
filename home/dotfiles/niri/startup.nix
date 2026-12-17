{
  programs.niri.settings.spawn-at-startup = [
    {
      command = [
        "dbus-update-activation-environment"
        "--systemd"
        "DISPLAY"
        "WAYLAND_DISPLAY"
        "XDG_CURRENT_DESKTOP"
      ];
    }
    {
      command = [
        "sh"
        "-c"
        "while ! busctl --user status org.gnome.Mutter.ScreenCast >/dev/null 2>&1; do sleep 0.2; done; systemctl --user restart xdg-desktop-portal-gnome xdg-desktop-portal"
      ];
    }
    {
      command = [
        "wl-paste"
        "--type"
        "text"
        "--watch"
        "cliphist"
        "store"
      ];
    }
    {
      command = [
        "wl-paste"
        "--type"
        "image"
        "--watch"
        "cliphist"
        "store"
      ];
    }
    { command = [ "noctalia" ]; }
    {
      command = [
        "sh"
        "-c"
        "sleep 5 && discord-phoenix --start-minimized"
      ];
    }
    {
      command = [
        "steam"
        "-silent"
      ];
    }
    {
      command = [
        "AyuGram"
        "-startintray"
      ];
    }
    {
      command = [
        "sh"
        "-c"
        "sleep 5 && happ"
      ];
    }
    {
      command = [
        "nautilus"
        "--gapplication-service"
      ];
    }
    {
      command = [
        "sh"
        "-c"
        "steam-run localsend_app --hidden"
      ];
    }
  ];
}
