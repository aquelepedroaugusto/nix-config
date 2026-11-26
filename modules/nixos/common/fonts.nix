{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      # Regular fonts.
      adwaita-fonts
      noto-fonts
      noto-fonts-color-emoji
      # Nerd fonts.
      nerd-fonts.roboto-mono
      nerd-fonts.jetbrains-mono
      nerd-fonts.adwaita-mono
      # Asian fonts.
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      ipafont
    ];
    enableDefaultPackages = true;

    fontconfig.defaultFonts = {
      serif = [
        "Noto Serif"
        "Noto Serif CJK JP"
      ];
      sansSerif = [
        "Adwaita Sans"
        "Noto Sans CJK JP"
      ];
      monospace = [
        "AdwaitaMono Nerd Font Mono"
        "Adwaita Mono"
        "Noto Sans Mono CJK JP"
      ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}