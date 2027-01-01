{ pkgs, lib, ... }:
{
  networking.hostName = "del-inspiron-14";
  networking.networkmanager.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
