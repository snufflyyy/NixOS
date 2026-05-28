{ pkgs, ... }:

{
  home.packages = with pkgs; [
    loupe # image viewer
    celluloid # mpv media player
  ];
}
