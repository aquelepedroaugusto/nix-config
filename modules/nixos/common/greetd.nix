{ pkgs, lib, ... }:

# NixOS-level module (not Home Manager): greetd as the login manager, with
# tuigreet as its greeter, launching niri.

let
  # Colors are ANSI names, resolved through the console palette set below.
  theme = builtins.concatStringsSep ";" [
    "container=black"      # panel background  -> 1d2021
    "text=white"           # general text      -> ebdbb2
    "input=white"          # typed text
    "border=green"         # panel border      -> 98971a
    "title=green"
    "greet=lightgreen"     # greeting          -> b8bb26
    "prompt=green"         # "Username:" etc.
    "time=darkgray"        # clock             -> 928374
    "action=lightblue"     # key hints         -> 83a598
    "button=blue"          # key labels (ESC, F2...) background -> 458588
  ];

  tuigreet = "${pkgs.tuigreet}/bin/tuigreet";
in
{
  # Needed so that `niri-session` exists system-wide, since the greeter starts
  # the session outside of your user profile.
  programs.niri.enable = true;

  services.greetd = {
    enable = true;
    settings.default_session = {
      # The greeter runs as an unprivileged user, on the first virtual terminal.
      user = "greeter";
      command = builtins.concatStringsSep " " [
        tuigreet
        "--time"                  # show date and time
        "--asterisks"             # feedback while typing the password
        "--remember"              # prefill the last username
        "--remember-session"      # preselect the last session
        "--theme" "'${theme}'"
        "--cmd" "niri-session"    # default session, started through systemd
      ];
    };
  };

  # tuigreet draws using the 16 ANSI colors of the Linux console, so the
  # gruvbox look comes from remapping the console palette (index 0-15).
  # This also themes the text console outside of tuigreet.
  console = {
    earlySetup = true;
    colors = [
      "1d2021" # 0  black         (background)
      "cc241d" # 1  red
      "98971a" # 2  green
      "d79921" # 3  yellow
      "458588" # 4  blue
      "b16286" # 5  magenta
      "689d6a" # 6  cyan
      "a89984" # 7  white / gray
      "928374" # 8  bright black (dark gray)
      "fb4934" # 9  bright red
      "b8bb26" # 10 bright green
      "fabd2f" # 11 bright yellow
      "83a598" # 12 bright blue
      "d3869b" # 13 bright magenta
      "8ec07c" # 14 bright cyan
      "ebdbb2" # 15 bright white  (foreground)
    ];
  };

  # Keep boot / service messages from being drawn over the greeter on tty1.
  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };
}