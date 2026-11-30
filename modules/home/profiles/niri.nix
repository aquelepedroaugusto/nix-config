{ ... }:

{
  imports = [
    ../desktop/niri.nix
    ../desktop/wlr-which-key.nix
    ../desktop/waybar.nix
    ../desktop/rofi.nix
    ../desktop/xdg.nix
    ../desktop/mako.nix
    ../desktop/swaylock.nix
    ../desktop/clipboard.nix
    ../desktop/swayidle.nix
    ../desktop/cursor.nix
    ../desktop/gtk.nix

    ../common/desktop-apps.nix
    ../common/firefox.nix
  ]; 
}