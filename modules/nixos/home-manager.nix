{ inputs, hostname, ... }:

{
  imports = [
    inputs.home-manager.nixosModules.default
  ];

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    users = {
      "braden" = import ../../hosts/${hostname}/home.nix;
    };
  };
}
