{ pkgs, ... }:

{
  users.users.braden = {
    isNormalUser = true;
    description = "Braden";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };
}
