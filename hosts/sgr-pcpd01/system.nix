{
  lib,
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

  # Intel Macs without a T2 chip have no UEFI Secure Boot.
  boot.loader.limine.secureBoot.enable = lib.mkForce false;

  # The built-in keyboard is on SPI, and is needed to enter the LUKS passphrase.
  boot.initrd.availableKernelModules = [
    "applespi"
    "intel_lpss_pci"
    "spi_pxa2xx_platform"
  ];

  # The Apple NVMe controller does not wake from D3cold after suspend.
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x106b", ATTR{device}=="0x2003", ATTR{d3cold_allowed}="0"
  '';

  users.users.${username}.initialPassword = "password";

  time.timeZone = "Asia/Tokyo";

  system.stateVersion = "26.11";
}
