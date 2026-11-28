{ ... }:

{
  programs.niri.enable = true;
  hardware.graphics.enable = true;

  # Required when home-manager.useUserPackages is set to true.
  environment.pathsToLink = [
    "/share/xdg-desktop-portal"
    "/share/applications"
  ];

  # Required to swaylock, otherwise it won't accept user passwords.
  security.pam.services.swaylock = {};
}