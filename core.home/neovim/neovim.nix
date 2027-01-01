{ pkgs, lib, ... }:
{
  home.sessionVariables = {
    EDITOR = "nvim";
  };

  programs.neovim = {
    enable = true;

    extraPackages = with pkgs; [
      ripgrep
      tree-sitter
    ];

    initLua = builtins.readFile ./init.lua;
  };
}
