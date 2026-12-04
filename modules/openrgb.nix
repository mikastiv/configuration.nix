{ pkgs, ... }:

{
  services.hardware.openrgb = {
    enable = true;
    startupProfile = "mikastiv";
    package = pkgs.openrgb-with-all-plugins;
  };
}
