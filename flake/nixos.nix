{ inputs, ...}:

let
  # Create a new NixOS configuration based on a hostname.
  mkHost = hostname:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };

      modules = [
        # Disko module to partitioning to the configuration.
        inputs.disko.nixosModules.disko
        # Home manager modules that integrates it to the system module.
        inputs.home-manager.nixosModules.home-manager
        ../hosts/${hostname}
        # Default NixOS modules, present in every configuration.
        ../modules/nixos/base/default.nix
      ];
    };
in
{
  flake.nixosConfigurations = {
    # In order to create a configuration for another machine, you use the following function like this:
    # foo = mkHost "foo";

    portatil = mkHost "portatil";
  };
}
