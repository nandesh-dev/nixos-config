{ pkgs, ... }:
{
  home.packages = [
    pkgs.prismlauncher
    pkgs.openjdk21
  ];
}
