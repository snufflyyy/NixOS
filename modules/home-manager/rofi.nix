{ config, vars, ... }:

{
  programs.rofi = {
    enable = true;
    extraConfig = {
      show-icons = true;
    };
    theme = let
      inherit (config.lib.formats.rasi) mkLiteral;
    in {
      "*" = {
        bg0 = mkLiteral "#${vars.backgroundColor}${vars.backgroundColorTransparency}";
        bg2 = mkLiteral "#363636C0";
        bg3 = mkLiteral "#${vars.borderColor}${vars.borderColorTransparency}";
        fg0 = mkLiteral "#E6E6E6";
        fg2 = mkLiteral "#969696";
        fg3 = mkLiteral "#3D3D3D";

        background-color = mkLiteral "transparent";
        font = "${vars.font} ${vars.fontSize}";
        text-color = mkLiteral "@fg0";
        margin  = mkLiteral "0px";
        padding = mkLiteral "0px";
        spacing = mkLiteral "0px";
       };

      "window" = {
        location      = mkLiteral "north";
        y-offset      = mkLiteral "calc(50% - 176px)";
        width         = 720;
        border-radius = mkLiteral "${vars.borderRadius}px";
        background-color = mkLiteral "@bg0";
      };

      "mainbox" = {
        padding = mkLiteral "12px";
      };

      "inputbar" = {
        background-color = mkLiteral "@bg0";
        border-color     = mkLiteral "@bg3";
        border        = mkLiteral "${vars.borderSize}px";
        border-radius = mkLiteral "${vars.borderRadius}px";
        padding  = mkLiteral "8px 16px";
        spacing  = mkLiteral "8px";
        children = mkLiteral "[ prompt, entry ]";
      };

      "prompt" = {
        text-color = mkLiteral "@fg2";
      };

      "entry" = {
        placeholder       = "Search";
        placeholder-color = mkLiteral "@fg3";
      };

      "message" = {
        margin           = mkLiteral "12px 0 0";
        border-radius    = mkLiteral "10px";
        border-color     = mkLiteral "@bg2";
        background-color = mkLiteral "@bg2";
      };

      "textbox" = {
        padding = mkLiteral "8px 24px";
      };

      "listview" = {
        margin  = mkLiteral "12px 0 0";
        lines   = 8;
        fixed-height = false;
      };

      "element" = {
        padding       = mkLiteral "8px 16px";
        spacing       = mkLiteral "8px";
        border-radius = mkLiteral "10px";
      };

      "element normal active" = {
        text-color = mkLiteral "@bg3";
      };

      "element alternate active" = {
        text-color = mkLiteral "@bg3";
      };

      "element selected normal, element selected active" = {
        background-color = mkLiteral "@bg2";
      };

      "element-icon" = {
        size           = mkLiteral "1em";
        vertical-align = mkLiteral "0.5";
      };

      "element-text" = {
        text-color = mkLiteral "inherit";
      };
    };
  };
}
