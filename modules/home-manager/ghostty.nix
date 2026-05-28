{ vars, ... }:

{
  programs.ghostty = {
    enable = true;
    systemd.enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    settings = {
      quit-after-last-window-closed = false;
      font-family = vars.font;
      background = "#${vars.backgroundColor}";
      background-opacity = 0.8;
    };
  };
}
