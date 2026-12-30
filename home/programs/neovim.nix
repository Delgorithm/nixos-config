{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    gcc
    gnumake
    nodejs
    tree-sitter
    lua51Packages.lua
    lua51Packages.luarocks
  ];

  home.sessionVariables.EDITOR = "nvim";

  programs.bash.shellAliases = {
    vim = "nvim";
  };

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim";
}
