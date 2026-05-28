{ ... }:

{
  services = {
    gvfs.enable = true; # needed for nautilus
    udisks2.enable = true; # needed for gnome-disk-utility
  };
}
