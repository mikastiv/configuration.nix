{
  pkgs-unstable,
  inputs,
  username,
  ...
}:

{
  imports = [ inputs.dms-plugin-registry.nixosModules.default ];

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;

    package = pkgs-unstable.hyprland;
    portalPackage = pkgs-unstable.xdg-desktop-portal-hyprland;
  };

  programs.dux-shell = {
    enable = true;
    package = pkgs-unstable.dux-shell;
    plugins = {
      amdGpuMonitor.enable = true;
    };
  };

  programs.dux-files = {
    enable = true;
    portal.enable = true;
    package = pkgs-unstable.dux-files;
  };

  programs.dux-calendar = {
    enable = true;
    package = pkgs-unstable.dux-calendar;
  };

  programs.dux-search = {
    enable = true;
    package = pkgs-unstable.dux-search;
  };

  xdg.mime.defaultApplications = {
    "inode/directory" = [ "dev.duxlabs.files.desktop" ];
    "image/avif" = [ "swayimg.desktop" ];
    "image/bmp" = [ "swayimg.desktop" ];
    "image/gif" = [ "swayimg.desktop" ];
    "image/heif" = [ "swayimg.desktop" ];
    "image/jpeg" = [ "swayimg.desktop" ];
    "image/jxl" = [ "swayimg.desktop" ];
    "image/png" = [ "swayimg.desktop" ];
    "image/svg+xml" = [ "swayimg.desktop" ];
    "image/tiff" = [ "swayimg.desktop" ];
    "image/webp" = [ "swayimg.desktop" ];
    "image/qoi" = [ "swayimg.desktop" ];
  };

  xdg.portal.config.hyprland = {
    default = [
      "hyprland"
      "gtk"
    ];
    "org.freedesktop.impl.portal.FileChooser" = [ "dfiles" ];
  };

  qt.enable = true;

  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qtengine";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
  };

  environment.systemPackages = with pkgs-unstable; [
    swayimg
    bibata-cursors
    papirus-icon-theme
    adw-gtk3
    qtengine
  ];

  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "hyprland";
    configHome = "/home/${username}";
    package = pkgs-unstable.dux-greeter;
  };

  services.power-profiles-daemon.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  hardware.graphics = {
    package = pkgs-unstable.mesa;
    enable32Bit = true;
    package32 = pkgs-unstable.pkgsi686Linux.mesa;
  };
}
