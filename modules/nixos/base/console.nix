{ lib, ... }:

{
  console = {
    font = "Lat2-Terminus16";
    # keyMap = "br-abnt2";
    useXkbConfig = true;
  };
  # Swap Escape and Caps Lock on the text console, which includes tuigreet.
  # The console keymap is generated from the xkb settings below. This applies to
  # every TTY, not only the greeter. (Your niri session has its own xkb options.)
  services.xserver.xkb = {
    layout = lib.mkDefault "br";
    options = "caps:swapescape";
  };
}