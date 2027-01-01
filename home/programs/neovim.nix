{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim

    # build plugins
    gcc
    gnumake
    tree-sitter

    # language servers
    nixd
    lua51Packages.lua
    lua51Packages.luarocks
    typescript-language-server
    vscode-langservers-extracted
    astro-language-server
    tailwindcss-language-server
    elixir-ls
  ];

  home.sessionVariables.EDITOR = "nvim";

  programs.bash.shellAliases = {
    vim = "nvim";
  };

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim";
}
