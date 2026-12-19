{pkgs, ...}: {
  imports = [
    ./shell/dms
    ./screenshot.nix
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  # xdg-desktop-portal-hyprland has no RemoteDesktop interface, which RustDesk
  # needs to be controlled under Wayland ("No such interface
  # org.freedesktop.portal.RemoteDesktop"). luminous provides it. A remote
  # desktop session picks its screen through the same backend, so ScreenCast
  # has to move to luminous as well; everything else stays on hyprland/gtk.
  xdg.portal = {
    extraPortals = [pkgs.xdg-desktop-portal-luminous];
    config.hyprland = {
      default = ["hyprland" "gtk"];
      "org.freedesktop.impl.portal.RemoteDesktop" = ["luminous"];
      "org.freedesktop.impl.portal.ScreenCast" = ["luminous"];
    };
  };

  environment.systemPackages = with pkgs; [
    libnotify

    # theming
    adw-gtk3
    adwaita-icon-theme
    tela-icon-theme
    hicolor-icon-theme
  ];

  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy = ["graphical-session.target"];
    wants = ["graphical-session.target"];
    after = ["graphical-session.target"];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };
}
