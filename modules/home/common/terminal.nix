{ ... }:

{
  programs.alacritty = {
    enable = true;
    settings = {
      # Font configuration.
      font = {
        normal = {
          family = "JetBrainsMono Nerd Font Mono";
          style = "Regular";
        };
        size = 12;
      };
    };
    # Select an Alacritty theme from the following repo:
    # https://github.com/alacritty/alacritty-theme/tree/master/themes
    theme = "gruvbox_dark";
  };
}