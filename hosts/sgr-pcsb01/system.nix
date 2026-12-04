{
  username,
  ...
}:
{
  imports = [
    ../../modules/system/nixos/bootloader.nix
    ../../modules/system/nixos/network.nix
    ../../modules/system/nixos/openssh.nix
    ../../modules/system/nixos/packages.nix
    ../../modules/system/nixos/programs.nix
    ../../modules/system/nixos/swap.nix
    ../../modules/system/nixos/system.nix
    ../../modules/system/nixos/users.nix
    ../../modules/system/nixos/virtualization.nix
    ../../modules/system/nixos/k3s.nix
    ./disko.nix
    ./hardware-configuration.nix
  ];

  boot.loader.limine.secureBoot.autoGenerateKeys = true;

  boot.initrd.luks.devices."cryptroot".crypttabExtraOpts = [ "tpm2-device=auto" ];

  users.users.${username} = {
    initialPassword = "password";
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA252WGflCOIZyHHAkbILs6yoBpkpVfuhaGmHMI8KCPx sglre6355@SGR-PCSB01"
    ];
  };

  time.timeZone = "Europe/London";

  system.stateVersion = "26.11";
}
