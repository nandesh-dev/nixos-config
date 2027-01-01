{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    libreoffice

    texliveFull
    texstudio

    kicad
    freecad

    gimp
    blender
  ];
}
