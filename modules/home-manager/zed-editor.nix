{ vars, ... }:

{
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "catppuccin" ];
    userSettings = {
      theme = "Catppuccin Macchiato";
      ui_font_size = 16;
      buffer_font_family = "${vars.font}";
      buffer_font_size = 14;
    };
  };
}
