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

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
      ...
    }@inputs:
    let
      inherit (nixpkgs.lib) genAttrs;

      user = "josh";

      # Everything a machine gets besides its platform's own modules.
      mkHost =
        {
          builder,
          platformModules,
        }:
        host:
        let
          specialArgs = {
            inherit
              inputs
              self
              user
              host
              ;
          };
        in
        builder {
          inherit specialArgs;
          modules = platformModules ++ [
            ./modules/shared
            ./hosts/${host}
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = specialArgs;
                users.${user}.imports = [ ./modules/home ];
              };
            }
          ];
        };

      mkDarwin = mkHost {
        builder = nix-darwin.lib.darwinSystem;
        platformModules = [
          ./modules/darwin
          home-manager.darwinModules.home-manager
        ];
      };

      mkNixos = mkHost {
        builder = nixpkgs.lib.nixosSystem;
        platformModules = [
          ./modules/nixos
          home-manager.nixosModules.home-manager
        ];
      };
    in
    {
      # To add a machine: create hosts/<name>/default.nix (hostPlatform and
      # stateVersions, see hosts/pro; on NixOS also import its
      # hardware-configuration.nix), then add <name> to the matching list.

      # $ sudo darwin-rebuild switch --flake .#<name>
      darwinConfigurations = genAttrs [ "pro" "mini" ] mkDarwin;

      # $ sudo nixos-rebuild switch --flake .#<name>
      nixosConfigurations = genAttrs [ ] mkNixos;
    };
}
