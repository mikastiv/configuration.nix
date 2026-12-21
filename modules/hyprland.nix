{ pkgs, inputs, ... }:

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
    plugins = {
      amdGpuMonitor.enable = true;
    };
  };
  programs.dux-files.enable = true;
  programs.dux-calendar.enable = true;
  programs.dux-search.enable = true;

  environment.systemPackages = with pkgs; [
    swayimg
    bibata-cursors
    libnotify
  ];

  # services.displayManager.ly.enable = true;
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "hyprland";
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
