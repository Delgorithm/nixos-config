{ inputs, ... }:

{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
    policies = {
      HardwareAcceleration = false;
      Preferences = {
        "gfx.webrender.software" = {
          Value = true;
          Status = "locked";
        };
        "gfx.canvas.accelerated" = {
          Value = false;
          Status = "locked";
        };
      };
    };
  };
}
