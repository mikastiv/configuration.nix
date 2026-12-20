{ pkgs, ... }:

{
  services.desktopManager.plasma6.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "breeze-fixed";
  };

  programs.kde-pim.enable = false;
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    aurorae
    elisa
    khelpcenter
    okular
    kate
    ktexteditor
    krdp
  ];

  environment.systemPackages = [
    (pkgs.runCommand "breeze-fixed" { } ''
      theme=$out/share/sddm/themes/breeze-fixed
      mkdir -p "$theme"
      cp -r ${pkgs.kdePackages.plasma-desktop}/share/sddm/themes/breeze/. "$theme/"
      chmod u+w "$theme/Main.qml"

      substituteInPlace "$theme/Main.qml" \
        --replace-fail "enabled: sddm.canHibernate" "visible: sddm.canHibernate" \
        --replace-fail "enabled: sddm.canSuspend" "visible: sddm.canSuspend"
    '')
  ];
}
