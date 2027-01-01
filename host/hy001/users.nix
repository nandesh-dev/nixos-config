{ ... }:
{
  users.users = {
    root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICEzUjEXRAVPs/cXKUS/8UvJHumTkEut2jJqxeplDK+5 nandesh.dev@gmail.com"
    ];
    nandesh = {
      isNormalUser = true;
      initialPassword = "1234";
      extraGroups = [
        "wheel"
        "networkmanager"
        "docker"
        "dialout"
        "plugdev"
      ];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICEzUjEXRAVPs/cXKUS/8UvJHumTkEut2jJqxeplDK+5 nandesh.dev@gmail.com"
      ];
    };
  };
}
