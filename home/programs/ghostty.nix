{ config, ... }:

{
  programs.ghostty = {
    enable = true;
    enableBashIntegration = true;
  };

  xdg.configFile."ghostty/config".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/ghostty/config";
}
