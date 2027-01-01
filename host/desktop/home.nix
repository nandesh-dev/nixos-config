{ inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  programs.dconf.enable = true;

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    users.nandesh = {
      imports = [
        (inputs.import-tree ../../core.home)
        (inputs.import-tree ../../host.home/desktop)
        {
          home.username = "nandesh";
          home.homeDirectory = "/home/nandesh";
          home.stateVersion = "26.05";
        }
      ];
    };
  };
}
