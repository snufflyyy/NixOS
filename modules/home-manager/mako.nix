{ lib, pkgs, vars, ... }:

{
  services.mako = {
    enable = true;
    settings = {
      default-timeout = 5000;
      
      font = vars.font;
      text-color = "#f8f8f2";

      background-color = "#${vars.backgroundColor}${vars.backgroundColorTransparency}";
      border-radius = vars.borderRadius;
      border-size = vars.borderSize;
      border-color = "#${vars.borderColor}${vars.borderColorTransparency}";
    };
  };

  home.packages = with pkgs; [
    libnotify
  ];
}
