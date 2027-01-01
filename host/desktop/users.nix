{ config, ... }:
{
  users.users.nandesh = {
    isNormalUser = true;
    initialPassword = "1234";
    hashedPasswordFile = config.sops.secrets.password.path;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
      "dialout"
      "plugdev"
    ];
  };
}
