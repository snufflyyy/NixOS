{ pkgs, vars, ... }:

{
  services.hyprpaper = {
    enable = true;
    settings = {
      wallpaper = {
        monitor = "";
        path = vars.wallpaper;
        fit_mode = "cover";
      };
      splash = false;
    };
  };
}
