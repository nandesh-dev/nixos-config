{ self, inputs, ... }:
{
  flake.homeModules.opencode =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.opencode ];
    };
}
