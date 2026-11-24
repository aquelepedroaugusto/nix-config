{ inputs, ... }:

{
  flake.homeConfigurations.augusto =
    inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;

      modules = [
        ../home/users/augusto
      ];
    };
}