{ pkgs, ... }:

# NixOS-level power management for laptops. Import it only from the laptop
# profile / host (e.g. modules/nixos/profiles/laptop.nix).
{
  # ----- Lid and power button (systemd-logind) -----
  # logind decides what happens on hardware events. Without this, closing the
  # lid does whatever the defaults say, which may not be what you want.
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    # Lid closed while an external monitor is connected: keep running.
    HandleLidSwitchDocked = "ignore";
    HandlePowerKey = "suspend";
  };

  # ----- CPU / platform tuning -----
  # TLP applies a power profile automatically depending on AC or battery.
  # It replaces power-profiles-daemon (they conflict), so that one is disabled.
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      # Turbo boost costs a lot of battery for short bursts of speed.
      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 0;

      # Optional: limit the charge to extend the battery's lifespan. This only
      # works on laptops whose firmware supports it (e.g. ThinkPads, some
      # ASUS, Dell, Framework). If you use it, set `full-at` in the waybar
      # battery module to the stop value.
      START_CHARGE_THRESH_BAT0 = 75;
      STOP_CHARGE_THRESH_BAT0 = 80;
    };
  };

  # ----- Battery information -----
  # D-Bus service that reports battery state. Window managers don't pull it
  # in, but some applications use it to show battery status.
  services.upower.enable = true;

  # Battery notifications, shown through mako.
  systemd.user.services.batsignal = {
    description = "Battery level notifications";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      # -w: warning level, -c: critical level, -f: full level,
      # -d 0: no "danger" action, -m: seconds between checks.
      ExecStart = "${pkgs.batsignal}/bin/batsignal -w 25 -c 10 -d 0 -f 80 -m 30";
      Restart = "on-failure";
    };
  };
}