{ pkgs, ... }:

{
  # Packages to be installed in the user environment.
  home.packages = with pkgs; [
    tree
    jq
  ];
}