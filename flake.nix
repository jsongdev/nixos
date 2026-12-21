{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs, ... } @inputs: {
    nixosConfigurations.jsbox = nixpkgs.lib.nixosSystem {
      system = "x84_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/jsbox/configuration.nix
      ];
    };
    
    nixosConfigurations.jstop = nixpkgs.lib.nixosSystem {
      system = "x84-64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/jstop/configuration.nix
      ];
  };
}
