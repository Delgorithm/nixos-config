{ ... }:

{
  programs.kitty = {
    enable = true;

    font = {
      name = "GeistMono Nerd Font";
      size = 12;
    };

    settings = {
      background_opacity = "0.95";
      enable_audio_bell = false;
    };
  };
}
