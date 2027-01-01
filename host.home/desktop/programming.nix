{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
let
  arduino_pkg = pkgs.arduino-ide.overrideAttrs (old: {
    propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [
      (pkgs.python3.withPackages (
        ps: with ps; [
          pyserial
          requests
        ]
      ))
    ];
    postFixup = (old.postFixup or "") + ''
      wrapProgram $out/bin/arduino-ide \
        --add-flags "--electronUserData=''${XDG_DATA_HOME:-$HOME/.local/share}/arduino"
    '';
  });
in
{
  home.sessionVariables = {
    PNPM_HOME = "${config.home.homeDirectory}/.cache/pnpm-store";
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "nandesh-dev";
        email = "nandesh.dev@gmail.com";
      };
      push = {
        autoSetupRemote = true;
      };
    };
  };

  home.packages =
    with pkgs;
    [
      nixfmt
      nil

      stylua
      lua-language-server

      prettier
      typescript-language-server
      nodejs_26
      pnpm
      tailwindcss-language-server

      stylelint

      rustfmt
      rust-analyzer

      go
      gopls

      buf

      black
      basedpyright

      marksman
      vscode-langservers-extracted

      qgroundcontrol

      inputs.opencode.packages.x86_64-linux.default
    ]
    ++ [ arduino_pkg ];
}
