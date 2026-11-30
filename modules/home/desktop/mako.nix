{ pkgs, ... }:

{
  services.mako = {
    enable = true;

    # Written to ~/.config/mako/config.
    # All options: https://github.com/emersion/mako/blob/master/doc/mako.5.scd
    settings = {
      # ----- Behaviour -----
      # Time in milliseconds before a notification expires (0 = never).
      default-timeout = 5000;
      # Maximum number of notifications on screen at the same time.
      max-visible = 5;
      # Newest first.
      sort = "-time";
      # Draw above fullscreen windows too.
      layer = "overlay";
      # Dismissed notifications kept for `makoctl restore`.
      max-history = 10;

      # ----- Layout -----
      anchor = "top-right";
      width = 360;
      height = 140;
      margin = 12;
      padding = 12;
      border-size = 2;
      border-radius = 0;
      # Summary in bold, followed by the body. The newline is escaped twice on
      # purpose: Nix must write a literal "\n" for mako to interpret.
      format = "<b>%s</b>\\n%b";
      markup = 1;
      actions = 1;

      # ----- Icons -----
      icons = 1;
      max-icon-size = 40;
      # Uncomment to look icons up in Papirus (also add the package below).
      # icon-path = "${pkgs.papirus-icon-theme}/share/icons/Papirus";

      # ----- Theme (gruvbox) -----
      font = "JetBrainsMono Nerd Font Mono 11";
      background-color = "#1d2021f2";
      text-color = "#ebdbb2";
      border-color = "#98971a";
      progress-color = "over #458588";

      # ----- Per-urgency overrides -----
      "urgency=low" = {
        border-color = "#928374";
        default-timeout = 3000;
      };
      "urgency=high" = {
        border-color = "#fb4934";
        # Critical notifications stay until dismissed.
        default-timeout = 0;
      };

      # ----- Do not disturb -----
      # Toggled with `makoctl mode -t do-not-disturb` (see toggle-dnd below).
      # Notifications are hidden, but still reach the history.
      "mode=do-not-disturb" = {
        invisible = 1;
      };
    };
  };

  # Small helper scripts, used by the niri binds and the waybar module.
  home.packages = [
    # Command line tool used to test the daemon. (notify-send)
    pkgs.libnotify

    # Prints the do-not-disturb state as JSON, in the format waybar expects.
    (pkgs.writeShellScriptBin "mako-status" ''
      if ${pkgs.mako}/bin/makoctl mode 2>/dev/null | ${pkgs.gnugrep}/bin/grep -qx do-not-disturb; then
        echo '{"alt": "dnd", "class": "dnd", "tooltip": "Do not disturb: on"}'
      else
        echo '{"alt": "default", "class": "default", "tooltip": "Do not disturb: off"}'
      fi
    '')

    # Toggles do-not-disturb and tells waybar to refresh the module (signal 2).
    (pkgs.writeShellScriptBin "toggle-dnd" ''
      ${pkgs.mako}/bin/makoctl mode -t do-not-disturb
      ${pkgs.procps}/bin/pkill -RTMIN+2 -x waybar || true
    '')
  ];
}