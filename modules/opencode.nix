{ self, inputs, ... }:
{
  flake.homeModules.opencode =
    { pkgs, ... }:
    {
      home.packages = [
        inputs.opencode.packages.x86_64-linux.default
      ];
    };
}
