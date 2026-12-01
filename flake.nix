{
  description = "Pedro Augusto's nix utilities.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    # Utility used to split a flake.nix file into separate "flake modules".
    flake-parts.url = "github:hercules-ci/flake-parts";

    # Used to set up and manage user environments.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Utility used to partition disk drives declaratively.
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, flake-parts, home-manager, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86-64-linux"
      ];

      imports = [
        ./flake/nixos.nix
        ./flake/home-manager.nix
      ];
    };
} 
