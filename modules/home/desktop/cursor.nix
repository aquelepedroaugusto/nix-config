{ pkgs, ... }:

let
  # Cursor size in pixels.
  cursorSize = 18;
in
{
  # Cursor theme configuration:
  home.pointerCursor = {
    enable = true;
    # Enable GTK cursor config generation:
    gtk.enable = true;
    # Enable Sway config generation.
    sway.enable = true;
    # The package that provides the cursor theme:
    package = pkgs.kdePackages.breeze;
    # Name of the cursor theme:
    name = "breeze_cursors";
    size = cursorSize;
  };
}