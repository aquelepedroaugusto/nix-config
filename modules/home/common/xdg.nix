{ config, ... }:

# A module to manage XDG settings in general, to prevent clogging 'home.nix'.

let
  # Hides an application from launchers (sets NoDisplay=true).
  # An entry of Type=Application needs an Exec key to be valid. Launchers such as
  # rofi discard invalid entries, which would let the package's own entry show up
  # again. The command is never run, since the entry is hidden.
  hidden = name: { inherit name; exec = "true"; noDisplay = true; };

  username = config.home.username;
in
{
  home.file = {
    # Create symlinks to desktop entries located in /etc/profiles/per-user...
    # in order create a "copy" of them in the user directory.
    # This is to get rid of Rofi entries in the application launcher.
    ".local/share/applications/rofi.desktop" = {
      source = config.lib.file.mkOutOfStoreSymlink "/etc/profiles/per-user/${username}/share/applications/rofi.desktop";
    };
    ".local/share/applications/rofi-theme-selector.desktop" = {
      source = config.lib.file.mkOutOfStoreSymlink "/etc/profiles/per-user/${username}/share/applications/rofi-theme-selector.desktop";
    };
  };

  xdg = {
    # ----- Desktop Entries -----
    # Add/override XDG entry files.
    desktopEntries = {
      # Get rid of the "Manage Printing" entry.
      cups = hidden "cups";
      # Get rid of the "Nix Manual" entry.
      nixos-manual = hidden "NixOS Manual";
      # Get rid of the "Neovim wrapper" entry.
      nvim = hidden "Neovim wrapper";
      # Get rid of the Rofi entries.
      rofi = hidden "Rofi";
      rofi-theme-selector = hidden "Rofi Theme Selector";
    };

    # ----- Desktop Portal -----
    # Enable XDG Desktop Portal.
    # This requires the following to be set in the system config:
    # environment.pathsToLink = [ "/share/xdg-desktop-portal" "/share/applications" ];
    portal = {
      enable = true;
      # This supposedly fixes bugs with xdg-open.
      xdgOpenUsePortal = true;

      # Which portal backend handles each interface, per compositor.
      # See portals.conf(5).
      config = {
        sway = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        };
        niri = {
          default = [ "gnome" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
        };
      };
    };

    # ----- Default Applications -----
    # Manage "Default Applications" through XDG mime.
    mimeApps = {
      enable = true;
      defaultApplications = {
        # Web browser.
        "x-scheme-handler/http"  = [ "firefox.desktop" ];
        "x-scheme-handler/https" = [ "firefox.desktop" ];

        # File manager (opens directories).
        "inode/directory" = [ "org.gnome.Nautilus.desktop" "nautilus-autorun-software.desktop" ];

        # Archive handler.
        "application/x-tar"            = [ "org.gnome.FileRoller.desktop" ];
        "application/x-compressed-tar" = [ "org.gnome.FileRoller.desktop" ];

        # Video player.
        "video/mp4" = [ "mpv.desktop" ];
        # Audio player.
        "audio/mpeg" = [ "org.gnome.Decibels.desktop" ];
        # Image viewer.
        "image/png" = [ "org.gnome.Loupe.desktop" ];
        # PDF reader.
        "application/pdf" = [ "xreader.desktop" ];

        # Torrent magnet links.
        "x-scheme-handler/magnet" = [ "de.haeckerfelix.Fragments.desktop" ];
        # FreeTube links.
        "x-scheme-handler/freetube" = [ "io.freetubeapp.FreeTube.desktop" ];
      };
    };
  };
}