{
  config,
  pkgs,
  lib,
  ...
}:

{
  nixpkgs.config.allowUnfree = true;

  services.foldingathome = {
    enable = true;
  };

  users.users.foldingathome = {
    isSystemUser = true;
    group = "foldingathome";
    home = "/var/lib/foldingathome";
  };

  users.groups.foldingathome = { };

  systemd.services.foldingathome.serviceConfig = {
    DynamicUser = lib.mkForce false;
    User = "foldingathome";
    Group = "foldingathome";
    StateDirectory = "foldingathome";

    CPUQuota = "20%";

    CPUSchedulingPolicy = "idle";
    IOSchedulingClass = "idle";
    Nice = lib.mkForce 19;

    MemoryHigh = "200M";
    MemoryMax = "256M";
  };
}
