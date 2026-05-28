{ inputs, ... }: 

{
  imports = [ inputs.silentSDDM.nixosModules.default ];

  programs.silentSDDM = {
    enable = true;
    theme = "default";
    settings."General".scale = 1.25;
  };
}
