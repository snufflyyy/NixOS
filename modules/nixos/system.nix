{ ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # zram
  zramSwap.enable = true;
  systemd.oomd.enable = true;

  system.stateVersion = "25.11";
}
