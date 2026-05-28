{ pkgs, vars, ... }:

let
  swayosdStyle = pkgs.writeText "style.css" ''
    window#osd {
      border-radius: ${vars.borderRadius}px;
      border: solid;
      border-width: ${vars.borderSize}px;
      border-color: #${vars.borderColor}${vars.borderColorTransparency};
      background: #${vars.backgroundColor}${vars.backgroundColorTransparency};
    }

    #container {
      margin: 16px;
    }

    image,
    label {
      color: white;
    }

    progressbar:disabled,
    image:disabled {
      opacity: 0.5;
    }

    progressbar {
      min-height: 6px;
      border-radius: 999px;
      background: transparent;
      border: none;
    }
    trough {
      min-height: inherit;
      border-radius: inherit;
      border: none;
      background: rgba(255, 255, 255, 0.5);
    }
    progress {
      min-height: inherit;
      border-radius: inherit;
      border: none;
      background: white;
   }
  '';
in
{
  services.swayosd = {
    enable = true;
    stylePath = toString swayosdStyle;
  };

  home.packages = with pkgs; [
    playerctl
  ];
}
