{ ... }:

{
  programs.kitty = {
    enable = true;

    font = {
      name = "GeistMono Nerd Font";
      size = 10;
    };

    settings = {
      confirm_os_window_close = 0;
      dynamic_background_opacity = true;
      background_opacity = "0.95";
      enable_audio_bell = false;
    };
  };
}
