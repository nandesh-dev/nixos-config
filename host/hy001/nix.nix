{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    nano
    git
    alacritty
  ];

  system.stateVersion = "26.05";
}
