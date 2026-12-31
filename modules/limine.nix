{ pkgs, ... }:

{
  boot.loader = {
    limine = {
      enable = true;
      package = pkgs.limine-full;
      secureBoot.enable = true;
      enrollConfig = true;
      panicOnChecksumMismatch = true;
      maxGenerations = 16;
      extraEntries = ''
        /Windows Boot Manager
            protocol: efi
            path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
            comment: Windows 11

      '';
      style.wallpapers = [
        pkgs.nixos-artwork.wallpapers.nineish-dark-gray.kdeFilePath
      ];
    };
    efi.canTouchEfiVariables = true;
    timeout = 15;
  };

  environment.systemPackages = with pkgs; [
    sbctl
  ];
}
