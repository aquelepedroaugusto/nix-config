{ ... }:

{
  imports = [
    # Git configuration.
    ../common/git.nix
    # CLI tools.
    ../common/cli-tools.nix
    # Neovim configuration.
    ../common/neovim.nix
    # Terminal
    ../common/terminal.nix
    # Shell configuration.
    ../common/shell.nix
  ];
}