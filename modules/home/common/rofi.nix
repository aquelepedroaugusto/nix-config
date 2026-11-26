{ pkgs, ... }:

{
  # Rofi: application launcher, dmenu replacement, etc.
  programs.rofi = {
    enable = true;

    # Stylesheet in .rasi format.
    theme = ../../../assets/rofi/styles.rasi;

    # Enabled modes. Keeping this list short also keeps startup fast.
    modes = [
      "drun"
      "emoji"
    ];

    # Installed plugins.
    plugins = with pkgs; [
      rofi-emoji
    ];

    extraConfig = {
      # ----- Application launcher (drun) -----

      # The message/icon to show before the app launcher prompt.
      display-drun = "";
      drun-display-format = "{icon}{name}";
      # The fields of the .desktop file that are considered when matching.
      drun-match-fields = "name,generic";
      # Requires the icon theme below to be installed (papirus-icon-theme).
      show-icons = true;
      icon-theme = "Papirus";
      # Disable the history of opened applications (defaults to alphabetical order).
      disable-history = true;

      # ----- Keybindings -----

      # Vim-style navigation.
      kb-row-up = "Up,Control+k";
      kb-row-down = "Down,Control+j";
      # Remap the defaults that conflict with the bindings above:
      # Control+k (remove to end of line) and Control+j (accept entry).
      kb-remove-to-eol = "Control+Shift+e";
      kb-accept-entry = "Control+m,Return,KP_Enter";
    };
  };
}
