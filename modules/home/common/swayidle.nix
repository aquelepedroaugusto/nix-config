{ config, pkgs, ... }:

let
  # Lock the screen, unless swaylock is already running.
  lock = "${pkgs.procps}/bin/pgrep -x swaylock || ${pkgs.swaylock}/bin/swaylock";

  # Turn monitors off / on through niri.
  display = status: "${pkgs.niri}/bin/niri msg action power-${status}-monitors";

  # Suspend only when running on battery, so a laptop on the charger doesn't
  # go to sleep in the middle of a download or a build.
  suspendOnBattery = pkgs.writeShellScript "suspend-on-battery" ''
    if ! ${pkgs.gnugrep}/bin/grep -qs 1 /sys/class/power_supply/A*/online; then
      ${pkgs.systemd}/bin/systemctl suspend
    fi
  '';
in
{
  services.swayidle = {
    enable = true;

    # Reactions to system events.
    events = [
      # Lock before suspending (lid closed, power key, idle suspend), so the
      # session is already locked when the laptop wakes up.
      { event = "before-sleep"; command = lock; }
      # Lock on request, e.g. from `loginctl lock-session`.
      { event = "lock"; command = lock; }
      # Make sure the monitors are back on after waking up.
      { event = "after-resume"; command = display "on"; }
    ];

    # Reactions to inactivity (seconds).
    timeouts = [
      # 5 minutes: lock the screen.
      { timeout = 300; command = lock; }
      # 10 minutes: turn the monitors off, and back on at the first activity.
      { timeout = 600; command = display "off"; resumeCommand = display "on"; }
      # 15 minutes: suspend, only on battery.
      { timeout = 900; command = "${suspendOnBattery}"; }
    ];
  };

  # Prevents idling (lock, monitor off, suspend) while audio is playing.
  systemd.user.services.sway-audio-idle-inhibit = {
    Unit = {
      Description = "Inhibit idle while audio is playing";
      PartOf = [ config.wayland.systemd.target ];
      After = [ config.wayland.systemd.target ];
    };
    Service = {
      ExecStart = "${pkgs.sway-audio-idle-inhibit}/bin/sway-audio-idle-inhibit";
      Restart = "on-failure";
    };
    Install.WantedBy = [ config.wayland.systemd.target ];
  };
}
