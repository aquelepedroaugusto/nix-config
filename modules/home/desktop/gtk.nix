{ config, pkgs, ... }:

{
  #gtk = {
  #  # Enable GTK theming and/or configuration.
  #  enable = true;

  #  iconTheme = {
  #    name = "Papirus";
  #    package = pkgs.papirus-icon-theme.override { color = "green"; };
  #  };

  #  theme = {
  #    name = "Gruvbox-Green-Dark";
  #    # Some Nix packages allow overriding their build options through
  #    # `override`. This one accepts, among others, `colorVariants` and
  #    # `themeVariants`. After building it with these values, the `themes`
  #    # folder of the result shows the final theme name, which is what the
  #    # `name` above has to match.
  #    package = pkgs.gruvbox-gtk-theme.override {
  #      colorVariants = [ "dark" ];
  #      themeVariants = [ "green" ];
  #    };
  #  };

  #  # Use the same theme for GTK4. This was added as a recommendation after a
  #  # Nix rebuild update.
  #  gtk4.theme = config.gtk.theme;
  #};
}
