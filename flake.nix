{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-darwin, home-manager, ... } @ inputs:
    let
      user = "josh";

      hmModule = host: {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit inputs user host; };
          users.${user}.imports = [ ./home.nix ];
        };
      };

      # macOS machine: $ sudo darwin-rebuild switch --flake .#<host>
      mkDarwin =
        host:
        nix-darwin.lib.darwinSystem {
          specialArgs = {
            inherit
              inputs
              self
              user
              host
              ;
          };
          modules = [
            ./modules/shared
            ./modules/darwin
            ./hosts/${host}
            home-manager.darwinModules.home-manager
            (hmModule host)
          ];
        };

      # NixOS machine: $ sudo nixos-rebuild switch --flake .#<host>
      mkNixos =
        host:
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              self
              user
              host
              ;
          };
          modules = [
            ./modules/shared
            ./modules/nixos
            ./hosts/${host}
            home-manager.nixosModules.home-manager
            (hmModule host)
          ];
        };
    in
    {
      darwinConfigurations = {
        pro = mkDarwin "pro";
      };

      nixosConfigurations = {
        # server = mkNixos "server";
      };

    };
}
