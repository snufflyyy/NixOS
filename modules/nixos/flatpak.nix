{ ... }:

{
  services.flatpak = {
    enable = true;
    packages = [
      "com.discordapp.Discord"
      "com.stremio.Stremio"
    ];
  };
}
