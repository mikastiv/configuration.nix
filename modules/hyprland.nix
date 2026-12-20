{ pkgs, inputs, ... }:

let
  hyprland-pkgs = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system};
  hyprland-legacyPkgs =
    inputs.hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;

    package = hyprland-pkgs.hyprland;
    portalPackage = hyprland-pkgs.xdg-desktop-portal-hyprland;
  };

  environment.systemPackages = with pkgs; [
    hyprpaper
    hyprlauncher
    hypridle
    hyprlock
    hyprsunset
    hyprpolkitagent
    hyprshutdown
    pavucontrol
    waybar
    kdePackages.dolphin
    kdePackages.spectacle
    kdePackages.gwenview
  ];

  boot.consoleLogLevel = 3; # hide warning messages about my headset in login screen
  services.displayManager.ly.enable = true;

  hardware.graphics = {
    package = hyprland-legacyPkgs.mesa;
    enable32Bit = true;
    package32 = hyprland-legacyPkgs.pkgsi686Linux.mesa;
  };
}
