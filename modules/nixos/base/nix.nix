{ ... }:

{
  # Enable Flakes permanently.
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}