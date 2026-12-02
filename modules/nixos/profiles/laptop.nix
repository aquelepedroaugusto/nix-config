{ lib, ... }:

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
    # Laptop power management.
    ../common/power-laptop.nix
    # Boot loader.
    ../common/systemd-boot.nix
  ];

  # Flag other modules can read to know that this profile is in use.
  options.custom.profiles.laptop.loaded = lib.mkOption {
    type = lib.types.bool;
    default = false;
    internal = true;
    description = "Whether the laptop profile is loaded on this host.";
  };

  config.custom.profiles.laptop.loaded = true;
}