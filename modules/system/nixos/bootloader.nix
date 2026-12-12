{
  pkgs,
  ...
}:
{
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      efi.canTouchEfiVariables = true;
      limine = {
        enable = true;
        secureBoot.enable = true;
        maxGenerations = 5;
        style = {
          wallpapers = [ ];
          interface = {
            helpHidden = true;
          };
        };
      };
    };
  };
}
