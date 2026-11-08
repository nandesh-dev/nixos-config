{ self, inputs, ... }:
{
  flake.homeModules.spotify =
    { pkgs, lib, ... }:
    {
      nixpkgs.config.allowUnfree = true;

      home.packages = [
        pkgs.spotify
      ];
    };
}
