{ config, pkgs, inputs, lib, ... }:

let
  vars = {
    backgroundColor = "242424";
    backgroundColorTransparency = "c0";
    borderColor = "afafaf";
    inactiveBorderColor = "353535";
    borderColorTransparency = "aa";
    borderRadius = "10";
    borderSize = "3";
    font = "JetBrainsMono Nerd Font";
    fontSize = "12";
    waybarFontSize = "15";

    wallpaper = "/home/braden/Pictures/Wallpapers/Bliss.jpg";

    hyprlandMonitors = [
      "Virtual-1, 1920x1200@60, 0x0, 1.0"
    ];
    hyprlandBlur = false;
    hyprlandShadow = false;
    hyprlandAnimations = false;
  };
in
{
  imports = [
    (import ../../modules/home-manager/fonts.nix { inherit pkgs; })
    (import ../../modules/home-manager/hyprland.nix { inherit pkgs config lib vars; })
    (import ../../modules/home-manager/waybar.nix { inherit pkgs vars; })
    (import ../../modules/home-manager/mako.nix { inherit lib pkgs vars; })
    (import ../../modules/home-manager/swayosd.nix { inherit pkgs vars; })
    (import ../../modules/home-manager/rofi.nix { inherit config vars; })
    (import ../../modules/home-manager/gnome-keyring.nix { inherit pkgs; })
    (import ../../modules/home-manager/ghostty.nix { inherit vars; })
    (import ../../modules/home-manager/neovim.nix { inherit vars; })
    (import ../../modules/home-manager/librewolf.nix { inherit inputs; })
    (import ../../modules/home-manager/nautilus.nix { inherit pkgs; })
    (import ../../modules/home-manager/gnome-system-monitor.nix { inherit pkgs; })
    (import ../../modules/home-manager/nixpkgs.nix { inherit pkgs; })
  ];

  home.username = "braden";
  home.homeDirectory = "/home/braden";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
