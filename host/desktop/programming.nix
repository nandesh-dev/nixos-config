{
  pkgs,
  lib,
  inputs,
  ...
}:
{
  imports = [
    inputs.probe-rs-rules.nixosModules.x86_64-linux.default
  ];

  hardware.probe-rs.enable = true;
}
