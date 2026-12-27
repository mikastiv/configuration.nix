{
  description = "mikastiv's flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland/v0.57.2";
    };

    dms = {
      url = "github:duxlabs-dev/dux-shell/v2.2.1";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    dms-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    mitos = {
      url = "github:mitos-editor/mitos";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    zig-completions = {
      url = "git+https://codeberg.org/ziglang/shell-completions";
      flake = false;
    };

    ziginit = {
      url = "git+https://codeberg.org/mikastiv/ziginit";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    flux-pro-display = {
      url = "git+https://codeberg.org/mikastiv/flux-pro-display";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    raddebugger = {
      url = "github:mikastiv/raddebugger-flake";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nur,
      flux-pro-display,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      host = "nixos";
      username = "mikastiv";

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [ nur.overlays.default ];
      };

      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.${host} = nixpkgs.lib.nixosSystem {
        inherit system;
        inherit pkgs;

        specialArgs = {
          inherit inputs;
          inherit host;
          inherit username;
          inherit pkgs-unstable;
        };

        modules = [
          ./configuration.nix
          ./hardware-configuration.nix

          ./modules/limine.nix

          # ./modules/plasma.nix
          ./modules/hyprland.nix

          ./modules/1password.nix
          ./modules/flux-pro-display.nix
          ./modules/openrgb.nix
          ./modules/qmk.nix
          ./modules/steam.nix
          ./modules/virtualisation.nix
          # ./modules/certificate.nix
          # ./modules/clamav.nix

          flux-pro-display.nixosModules.default
        ];
      };

      homeConfigurations.${username} = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = {
          inherit username;
          inherit host;
          inherit pkgs-unstable;
          inherit inputs;
        };

        modules = [ ./home.nix ];
      };
    };
}
