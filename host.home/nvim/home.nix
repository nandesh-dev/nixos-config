{ lib, ... }:
{
  home.username = "nvim";
  home.homeDirectory = "/tmp/nvim";
  home.stateVersion = "26.05";
  dconf.enable = lib.mkForce false;
}
