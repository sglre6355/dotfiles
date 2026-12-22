{
  pkgs,
  ...
}:
{
  imports = [
    ../../profiles/sglre6355.nix

    ../../modules/home/linux/desktop.nix
    ../../modules/home/common/fonts.nix
    ../../modules/home/common/remote-desktop.nix
    ../../modules/home/linux/wayland.nix
    ../../modules/home/linux/mako.nix
    ../../modules/home/linux/sway.nix
    ../../modules/home/linux/computer-use.nix
    ../../modules/home/linux/wine.nix
  ];

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    audacity
    bambu-studio
    prismlauncher
    osu-lazer-bin
  ];

  programs.obs-studio.plugins = with pkgs.obs-studio-plugins; [
    obs-vaapi
  ];
}
