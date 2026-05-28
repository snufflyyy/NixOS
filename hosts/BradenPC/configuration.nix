{ config, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/system.nix
    ../../modules/nixos/boot.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/bluetooth.nix
    ../../modules/nixos/audio.nix
    ../../modules/nixos/amd-graphics.nix
    ../../modules/nixos/time.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/xserver.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/home-manager.nix
    ../../modules/nixos/nixpkgs.nix
    ../../modules/nixos/flatpak.nix
    ../../modules/nixos/openrgb.nix
    ../../modules/nixos/sddm.nix
    ../../modules/nixos/silentSDDM.nix
    ../../modules/nixos/vim.nix
    ../../modules/nixos/hyprland.nix
    ../../modules/nixos/services.nix
    ../../modules/nixos/mullvad-vpn.nix
    ../../modules/nixos/steam.nix
  ];

  system.stateVersion = "25.11";
}
