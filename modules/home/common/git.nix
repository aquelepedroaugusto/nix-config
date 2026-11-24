{ ... }:

{
  programs.git = {
    enable = true;
    
    settings = {
      user = {
        name = "Pedro Augusto";
        email = "aquelepedroaugusto@gmail.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };
}