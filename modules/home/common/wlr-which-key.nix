{ ... }:

{
  programs.wlr-which-key = {
    # This program is used to handle binding modes in Niri, since it doesn't
    # implement them by default.
    enable = true;

    # Written to ~/.config/wlr-which-key/config.yaml
    settings = {
      # Theming
      font = "JetBrainsMono Nerd Font Mono 12";
      background = "#1d2021d0";
      color = "#ebdbb2";
      border = "#98971a";
      separator = " ➜ ";
      border_width = 2;
      corner_r = 0;
      padding = 30;        # Defaults to corner_r
      rows_per_column = 5; # No limit by default
      column_padding = 30; # Defaults to padding

      # Anchor and margin
      # One of center, left, right, top, bottom, bottom-left, top-left, etc.
      anchor = "center";
      # Only relevant when anchor is not center
      margin_right = 0;
      margin_bottom = 0;
      margin_left = 0;
      margin_top = 0;

      # namespace to use for the layer shell surface
      # namespace = "wlr_which_key";

      # Permits key bindings that conflict with compositor key bindings.
      # Default is `false`.
      inhibit_compositor_keyboard_shortcuts = true;

      # Try to guess the correct keyboard layout to use. Default is `false`.
      auto_kbd_layout = true;

      menu = [
        {
          key = "Ctrl+Alt+Delete";
          desc = "System";
          submenu = [
            { key = "Logo+Delete";      desc = "Power off";   cmd = "shutdown -h now"; }
            { key = "Logo+Ctrl+Delete"; desc = "Reboot";      cmd = "reboot"; }
            { key = "q";                desc = "Quit Niri";   cmd = "niri msg action quit"; }
            { key = "r";                desc = "Reload Niri"; cmd = "systemctl restart --user niri.service"; }
            #{ key = "l";                desc = "Lock Screen"; cmd = "swaylock"; }
          ];
        }
      ];
    };
  };
}