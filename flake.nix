{
  description = "NixOS configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs, ... }:
    {
      modulesPath = ./modules;

      nixosConfigurations.lenuvo-t480 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit self; };
        modules = [
          self.modulesPath
          ./hosts/lenuvo-t480/configuration.nix
        ];
      };

      nixosConfigurations.precision-3551 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit self; };
        modules = [
          self.modulesPath
          ./hosts/precision-3551/configuration.nix
        ];
      };
    };
}
