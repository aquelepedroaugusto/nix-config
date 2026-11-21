{ inputs, ...}:

let
  # Create a new NixOS configuration based on a hostname.
  mkHost = hostname:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };

      modules = [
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
