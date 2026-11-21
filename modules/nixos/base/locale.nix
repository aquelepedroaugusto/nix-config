{ lib, ... }:

{
  # Default language for program messages, dates and times, etc.
  i18n.defaultLocale = "en_US.UTF-8";

  time.timeZone = lib.mkDefault "America/Sao_Paulo"; 
}