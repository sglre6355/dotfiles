{
  username,
  ...
}:
{
  imports = [
    ../../modules/system/nixos
    ../../modules/system/nixos/computer-use.nix
    ./disko.nix
    ./hardware-configuration.nix
  ];

  boot.loader.limine.secureBoot.autoGenerateKeys = true;

  boot.initrd.luks.devices."cryptroot".crypttabExtraOpts = [ "tpm2-device=auto" ];

  users.users.${username}.initialPassword = "password";

  time.timeZone = "Asia/Tokyo";

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  programs.steam.enable = true;

  system.stateVersion = "26.11";
}
