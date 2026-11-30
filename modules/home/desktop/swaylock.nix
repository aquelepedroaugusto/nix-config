{ ... }:

let
  # Same wallpaper as niri, relative to this file (modules/home/common/swaylock.nix).
  wallpaperPath = ../../../assets/niri/wallpaper.png;
in
{
  # Uses the original swaylock (pkgs.swaylock, the module's default package).
  programs.swaylock = {
    enable = true;

    # Written to ~/.config/swaylock/config. `true` writes the bare flag.
    # Colors are RRGGBB or RRGGBBAA, without a leading '#'.
    settings = {
      # ----- Behaviour -----
      daemonize = true;                # return immediately, keep the lock running
      ignore-empty-password = true;
      show-failed-attempts = true;

      # ----- Background -----
      image = "${wallpaperPath}";
      scaling = "fill";

      # ----- Ring -----
      font = "JetBrainsMono Nerd Font Mono";
      font-size = 24;
      indicator-radius = 100;
      indicator-thickness = 8;

      # ----- Colors (gruvbox) -----
      # Fill of the circle.
      inside-color = "1d2021d9";
      inside-clear-color = "1d2021d9";
      inside-caps-lock-color = "1d2021d9";
      inside-ver-color = "1d2021d9";
      inside-wrong-color = "1d2021d9";

      # Outline of the circle.
      ring-color = "98971a";           # idle: green
      ring-clear-color = "d79921";     # input cleared: yellow
      ring-caps-lock-color = "d79921";
      ring-ver-color = "458588";       # verifying: blue
      ring-wrong-color = "fb4934";     # wrong password: red

      # Highlight segments that appear while typing.
      key-hl-color = "b8bb26";
      bs-hl-color = "fb4934";
      caps-lock-key-hl-color = "fabd2f";
      caps-lock-bs-hl-color = "fb4934";

      # Text and separators.
      text-color = "ebdbb2";
      text-clear-color = "ebdbb2";
      text-caps-lock-color = "fabd2f";
      text-ver-color = "83a598";
      text-wrong-color = "fb4934";
      line-color = "00000000";
      line-clear-color = "00000000";
      line-caps-lock-color = "00000000";
      line-ver-color = "00000000";
      line-wrong-color = "00000000";
      separator-color = "00000000";
    };
  };
}