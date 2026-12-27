{
  pkgs,
  inputs,
  username,
  ...
}:

let
  hyprland-pkgs = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system};
  hyprland-legacyPkgs =
    inputs.hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [ inputs.dms-plugin-registry.nixosModules.default ];

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;

    package = hyprland-pkgs.hyprland;
    portalPackage = hyprland-pkgs.xdg-desktop-portal-hyprland;
  };

  programs.dux-shell = {
    enable = true;
    package = inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.default;
    plugins = {
      amdGpuMonitor.enable = true;
    };
  };

  programs.dux-files = {
    enable = true;
    portal.enable = true;
  };

  xdg.mime.defaultApplications = {
    "inode/directory" = [ "dev.duxlabs.files.desktop" ];
  };
  xdg.portal.config.hyprland = {
    default = [
      "hyprland"
      "gtk"
    ];
    "org.freedesktop.impl.portal.FileChooser" = [ "dfiles" ];
  };

  programs.dux-calendar.enable = true;
  programs.dux-search.enable = true;

  qt.enable = true;

  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qtengine";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
  };

  environment.systemPackages = with pkgs; [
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
  };

  services.power-profiles-daemon.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  hardware.graphics = {
    package = hyprland-legacyPkgs.mesa;
    enable32Bit = true;
    package32 = hyprland-legacyPkgs.pkgsi686Linux.mesa;
  };
}
