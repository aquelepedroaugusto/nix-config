{ ... }:

{
  imports = [
    ../../../modules/home/profiles/developer.nix
    ../../../modules/home/profiles/niri.nix
  ];

  home = {
    username = "augusto";
    homeDirectory = "/home/augusto";

    # Set this when creating your Home Manager configuration.
    # Do not change it casually when updating Home Manager.
    stateVersion = "26.05";
  };
}