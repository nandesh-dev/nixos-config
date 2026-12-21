{ self, inputs, ... }:
{
  flake.homeModules.neovim =
    { pkgs, lib, ... }:
    {
      programs.neovim = {
        enable = true;

        extraPackages = with pkgs; [
          ripgrep
          tree-sitter
        ];

        initLua = builtins.readFile ./init.lua;
      };
    };
}
