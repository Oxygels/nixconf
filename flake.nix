{
  inputs = {
    # Supply-chain cooldown: scripts/update.sh locks
    # to commits >= 7 days old. Do not run a plain `nix flake update` on them.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    secret = {
      url = "git+ssh://git@github.com/Oxygels/nixconf-s.git";
      flake = false;
    };

    nixconf-s-wsl = {
      url = "git+ssh://git@github.com/Oxygels/nixconf-s-wsl.git";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      disko,
      nixos-wsl,
      sops-nix,
      secret,
      nixconf-s-wsl,
      ...
    }@inputs:
    let
      mkHost =
        {
          hostname,
          system ? "x86_64-linux",
          username,
          gui ? true,
          disk ? true,
          secrets ? true,
          secretModules ? [ "${secret}/home" ],
          extraModules ? [ ],
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs hostname username; };
          modules = [
            ./modules/nixos/core
            ./hosts/${hostname}
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "bak";
              home-manager.extraSpecialArgs = inputs // {
                inherit username hostname;
              };
              home-manager.users.${username}.imports = [
                ./modules/home/core
                ./hosts/${hostname}/home.nix
              ]
              ++ nixpkgs.lib.optional gui ./modules/home/gui
              ++ nixpkgs.lib.optionals secrets (
                [ sops-nix.homeManagerModules.sops ] ++ secretModules
              );
            }
          ]
          ++ nixpkgs.lib.optionals gui [
            ./modules/nixos/gui
          ]
          ++ nixpkgs.lib.optionals disk [
            disko.nixosModules.disko
            # Called with `{ }` so `device` stays the placeholder here; the
            # real value comes only from `--argstr device` on the disko CLI.
            (import ./modules/nixos/core/disk-config.nix { })
          ]
          ++ extraModules;
        };
    in
    {
      nixosConfigurations = {
        tower = mkHost {
          hostname = "tower";
          username = "oxy";
        };
        laptop = mkHost {
          hostname = "laptop";
          username = "oxy";
        };
        wsl = mkHost {
          hostname = "wsl";
          username = "oxy";
          gui = false;
          disk = false;
          secrets = true;
          secretModules = [ "${nixconf-s-wsl}/home" ];
          extraModules = [
            nixos-wsl.nixosModules.default
            "${nixconf-s-wsl}"
          ];
        };
      };
      packages.x86_64-linux = {
        tower-vm = self.nixosConfigurations.tower.config.system.build.vm;
        laptop-vm = self.nixosConfigurations.laptop.config.system.build.vm;
      };
    };
}
