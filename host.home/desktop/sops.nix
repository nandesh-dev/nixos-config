{ config, inputs, ... }:
{
  imports = [
    inputs.sops-nix.homeManagerModules.sops
  ];

  sops = {
    age.keyFile = "/var/lib/sops/keys.txt";
    defaultSopsFile = ../../secrets/desktop.yaml;

    secrets = {
      ssh = {
        path = "${config.home.homeDirectory}/.ssh/id_ed25519";
        mode = "0600";
      };
      openrouter = {
        path = "${config.home.homeDirectory}/.config/nvim/.openrouter";
        mode = "0600";
      };
      groq = {
        path = "${config.home.homeDirectory}/.config/nvim/.groq";
        mode = "0600";
      };
      nvidia-nim = {
        path = "${config.home.homeDirectory}/.config/nvim/.nvidia-nim";
        mode = "0600";
      };
      google = {
        path = "${config.home.homeDirectory}/.config/nvim/.google";
        mode = "0600";
      };
    };
  };
}
