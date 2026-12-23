{
  self,
  inputs,
  ...
}:
{
  imports = [
    inputs.home-manager.flakeModules.home-manager
  ];
  flake.nixosConfigurations.hy001 = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.nix
      self.nixosModules.ssh-hy001
      (
        {
          pkgs,
          config,
          lib,
          modulesPath,
          ...
        }:
        {
          # hardware
          imports = [
            inputs.home-manager.nixosModules.default
            (modulesPath + "/profiles/qemu-guest.nix")
          ];

          boot.initrd.availableKernelModules = [
            "ata_piix"
            "uhci_hcd"
            "virtio_pci"
            "virtio_scsi"
            "sd_mod"
          ];
          boot.initrd.kernelModules = [ ];
          boot.kernelModules = [ "kvm-amd" ];
          boot.extraModulePackages = [ ];

          boot.loader.grub = {
            enable = true;
            efiSupport = true;
            device = "nodev";
            efiInstallAsRemovable = true;
          };

          fileSystems."/" = {
            device = "/dev/disk/by-uuid/f222513b-ded1-49fa-b591-20ce86a2fe7f";
            fsType = "ext4";
          };

          fileSystems."/boot" = {
            device = "/dev/disk/by-uuid/12CE-A600";
            fsType = "vfat";
            options = [
              "fmask=0022"
              "dmask=0022"
            ];
          };

          swapDevices = [ ];

          nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

          # normal

          services.openssh = {
            enable = true;
            settings = {
              PermitRootLogin = "prohibit-password";
              PasswordAuthentication = false;
            };
          };

          users.users.root.openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICEzUjEXRAVPs/cXKUS/8UvJHumTkEut2jJqxeplDK+5 nandesh.dev@gmail.com"
          ];

          users.users.nandesh = {
            isNormalUser = true;
            initialPassword = "1234";
            extraGroups = [
              "wheel"
              "networkmanager"
              "docker"
              "dialout"
              "plugdev"
            ];
          };

          environment.systemPackages = with pkgs; [
            nano
            git
            alacritty
          ];

          system.stateVersion = "26.05";

          programs.dconf.enable = true; # required for home-manager to work
          home-manager = {
            users.nandesh = {
              imports = [
                self.homeModules.neovim
                {
                  home.username = "nandesh";
                  home.homeDirectory = "/home/nandesh";
                  home.stateVersion = "26.05";
                }
              ];
            };
          };
        }
      )
    ];
  };
}
