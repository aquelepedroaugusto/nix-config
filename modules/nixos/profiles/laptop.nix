{ ... }:

{
  imports = [
    # System setup for niri.
    ../common/niri.nix
    # Font configuration.
    ../common/fonts.nix
    # Make resources available to non-nix applications. (icons, themes and fonts)
    ../common/non-nix-app-fix.nix
    # Display manager.
    ../common/greetd.nix
  ];
}