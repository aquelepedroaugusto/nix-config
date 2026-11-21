{
  description = "Pedro Augusto's nix utilities.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    # Utility used to split a flake.nix file into separate "flake modules".
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ self, nixpkgs, flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86-64-linux"
      ];

      imports = [
        ./flake/nixos.nix
      ];
    };
} 
