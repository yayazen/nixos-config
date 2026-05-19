{ config, ... }:
{
  imports = [
    ../hyprland.nix
  ];

  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Paris";

  # power management
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # bluetooth
  services.blueman.enable = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = false;

  # to make software like Dolphin find usb drives
  services.udisks2.enable = true;
}
