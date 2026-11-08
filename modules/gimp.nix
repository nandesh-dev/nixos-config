{ self, inputs, ... }:
{
  flake.homeModules.gimp =
    { pkgs, lib, ... }:
    {
      home.packages = [
        pkgs.gimp
      ];
    };
}
