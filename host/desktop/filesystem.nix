{
  pkgs,
  lib,
  inputs,
  ...
}:
{
  imports = [
    inputs.preservation.nixosModules.default
    inputs.disko.nixosModules.default
  ];

  fileSystems."/nix".neededForBoot = true;
  fileSystems."/persistent".neededForBoot = true;

  disko.devices.nodev = {
    "/" = {
      fsType = "tmpfs";
      mountOptions = [
        "size=25%"
        "mode=755"
      ];
    };
  };

  disko.devices.disk.main = {
    device = "/dev/nvme0n1";
    type = "disk";

    content.type = "gpt";

    content.partitions.boot = {
      name = "boot";
      size = "1M";
      type = "EF02";
    };

    content.partitions.esp = {
      name = "ESP";
      size = "1G";
      type = "EF00";

      content = {
        type = "filesystem";
        format = "vfat";
        mountpoint = "/boot";
      };
    };

    content.partitions.swap = {
      size = "4G";

      content = {
        type = "swap";
        resumeDevice = true;
      };
    };

    content.partitions.root = {
      name = "root";
      size = "100%";

      content = {
        type = "btrfs";
        extraArgs = [ "-f" ];

        subvolumes = {
          "persistent" = {
            mountOptions = [ "noatime" ];
            mountpoint = "/persistent";
          };

          "nix" = {
            mountOptions = [
              "compress=zstd"
              "noatime"
            ];
            mountpoint = "/nix";
          };

          "snapshots" = {
            mountOptions = [
              "compress=zstd"
              "noatime"
            ];
            mountpoint = "/.snapshots";
          };
        };
      };
    };
  };

  systemd.services.clean-downloads = {
    description = "Delete Downloads items older than 7 days";

    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.findutils}/bin/find /home/nandesh/Downloads -mindepth 1 -maxdepth 1 -mtime +7 -exec ${pkgs.coreutils}/bin/rm -rf -- {} +";
    };
  };

  systemd.timers.clean-downloads = {
    description = "Run Downloads cleanup daily";

    wantedBy = [ "timers.target" ];

    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
    };
  };

  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      directories = [
        "/etc/nixos"
        "/var/lib/bluetooth"
        "/var/db/sudo/lectured"
        "/var/lib/docker/"
        "/var/log"
        "/etc/NetworkManager/system-connections/"
        {
          directory = "/var/lib/nixos";
          inInitrd = true;
        }
      ];

      files = [
        {
          file = "/var/lib/sops/keys.txt";
          inInitrd = true;
        }
        {
          file = "/etc/machine-id";
          inInitrd = true;
          how = "symlink";
          configureParent = true;
        }
      ];

      users.nandesh = {
        directories = [
          ".local/"
          ".cache/"
          ".ssh/"
          ".config/BraveSoftware/Brave-Browser"
          ".config/obsidian"
          ".config/libreoffice"
          ".config/blender"
          ".config/kicad"
          ".config/FreeCAD"
          ".config/texstudio"
          ".config/spotify"
          ".arduinoIDE"
          ".arduino15"
          "go"
          "Documents"
          "Downloads"
          "Projects"
          "Minecraft"
          "Obsidian"
        ];
        files = [ ];
      };
    };
  };

  systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];

  systemd.services.systemd-machine-id-commit = {
    unitConfig.ConditionPathIsMountPoint = [
      ""
      "/persistent/etc/machine-id"
    ];
    serviceConfig.ExecStart = [
      ""
      "systemd-machine-id-setup --commit --root /persistent"
    ];
  };
}
