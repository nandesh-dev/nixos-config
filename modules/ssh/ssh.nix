{ self, inputs, ... }:
{
  flake.homeModules.ssh =
    { pkgs, lib, ... }:
    {
      home.file.".ssh/id_ed25519.pub".source = ./id_ed25519.pub;
    };
  flake.nixosModules.ssh-hy001 =
    { pkgs, lib, ... }:
    {
      users.users.nandesh.openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICEzUjEXRAVPs/cXKUS/8UvJHumTkEut2jJqxeplDK+5 nandesh.dev@gmail.com"
      ];
    };
}
