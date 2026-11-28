{ pkgs, ... }:

{
  # ----- Clipboard tools -----
  # wl-copy / wl-paste, the standard command-line clipboard for Wayland.
  home.packages = [
    pkgs.wl-clipboard

    # Picker for the history: choose an entry and put it back on the clipboard.
    # Swap `rofi -dmenu ...` for another dmenu-style launcher if you prefer.
    (pkgs.writeShellApplication {
      name = "clipboard-history";
      runtimeInputs = [ pkgs.cliphist pkgs.wl-clipboard ];
      text = ''
        # Exit quietly if nothing was selected (e.g. Escape was pressed).
        selection=$(cliphist list | rofi -dmenu -display-columns 2 -p "Clipboard") || exit 0
        printf '%s' "$selection" | cliphist decode | wl-copy
      '';
    })
  ];

  # ----- Clipboard history -----
  # Runs `wl-paste --watch cliphist store` as a systemd user service, which
  # records everything that is copied (text and, optionally, images).
  services.cliphist = {
    enable = true;
    allowImages = true;
    extraOptions = [
      "-max-items" "200"
      "-max-dedupe-search" "10"
    ];
  };

  # ----- Clipboard persistence -----
  # Wayland drops the clipboard when the application that owns it closes.
  # wl-clip-persist keeps a copy of the clipboard contents, in every MIME type
  # offered, so formatting survives. (Re-copying text from the history would
  # lose the original formats.)
  services.wl-clip-persist = {
    enable = true;
    clipboardType = "regular";
  };
}
