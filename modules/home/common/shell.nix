
{ ... }:

let
  promptColors = {
    green = "\\[\\e[32m\\]";
    yellow = "\\[\\e[33m\\]";
    reset = "\\[\\e[0m\\]";
  };
in
{
  programs.bash = {
    enable = true;

    shellAliases = {
      cod = "codium";

      # Node.js development.
      pn = "npx pnpm";

    };

    # Commands for interactive Bash shells.
    initExtra = ''
      # Prompt definition.
      PS1="${promptColors.green}\u@\h${promptColors.reset}: \W${promptColors.yellow} \$ ${promptColors.reset}"

      # Enable Vim-style command-line editing.
      set -o vi
    '';
  };
}
