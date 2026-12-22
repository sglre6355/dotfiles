{
  lib,
  pkgs,
  hostPlatform,
  llmAgentsPkgs,
  ...
}:
{
  imports = [
    ./core.nix

    ../modules/home/common/neovim.nix

    ../modules/home/common/firefox.nix
    ../modules/home/common/wezterm.nix

    ../modules/home/common/veracrypt.nix
    ../modules/home/common/rtorrent.nix

    ../modules/home/common/antigravity-cli.nix
    ../modules/home/common/claude-code.nix
    ../modules/home/common/codex.nix
    ../modules/home/common/devenv.nix
    ../modules/home/common/kubernetes.nix
    ../modules/home/common/opencode.nix
    ../modules/home/common/podman.nix
  ]
  ++ lib.optionals hostPlatform.isLinux [
    ../modules/home/linux/junction.nix
  ];

  home.username = lib.mkDefault "sglre6355";
  home.homeDirectory = lib.mkDefault "/home/sglre6355";

  home.packages = with pkgs; [
    ffmpeg
    gimp
    imagemagick
    poppler-utils

    android-tools
    google-cloud-sdk

    unar

    llmAgentsPkgs.claude-desktop
  ];

  programs.zsh.initContent = /* zsh */ ''
    nix() {
      if [[ "$1" == develop ]]; then
        shift
        command nix develop "$@" -c zsh
      else
        command nix "$@"
      fi
    }
  '';

  programs.git = {
    enable = true;
    includes = [
      {
        contents = {
          user = {
            email = "sglre6355@gmail.com";
            name = "sglre6355";
          };
        };
      }
    ];
  };

  programs.discord = {
    enable = true;
    settings.SKIP_MODULE_UPDATE = true;
  };

  programs.obs-studio.enable = true;
}
