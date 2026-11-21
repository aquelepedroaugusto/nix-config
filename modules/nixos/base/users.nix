{ pkgs, ... }:

{
  # Define user account. Password is set through passwd.
  users.users.augusto = {
    isNormalUser = true;
    # The 'wheel' group enables 'sudo' for the user.
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      # Packages unique to the user.
    ];
  };
}