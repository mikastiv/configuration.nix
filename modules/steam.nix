{ pkgs-unstable, ... }:

{
  programs.steam = {
    enable = true;
    protontricks.enable = true;
    extraCompatPackages = [ pkgs-unstable.proton-ge-bin ];
  };
}
