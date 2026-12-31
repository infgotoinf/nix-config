# Template from https://github.com/nix-community/disko/blob/master/example/btrfs-only-root-subvolume.nix
{
  disko.devices = {
    disk = {
      main = {
        type = "disk";
        device = "/dev/sdX"; # Consider changing device to desired one. 'lsblk' to list all devices
        content = {
          type = "gpt";
          partitions = {
            # Lagacy BIOS
            MBR = {
              type = "EF02";
              size = "1M";
              priority = 1;
            };

            # EFI
            ESP = {
              priority = 2;
              # Since NixOS stores all installed kernels' versions in boot, I don't recommend going below 1G
              # (I personaly had annoying problems with 0.5G boot)
              # https://discourse.nixos.org/t/boot-partition-is-too-small-and-becoming-full/32194
              size = "1G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
              };
            };

            swap = {
              size = "YOUR-RAM-SIZE"; # For example "8G" or "16G"
              # size = "8G";
              # size = "12G";
              # size = "16G";
              # size = "32G";
              content = {
                type = "swap";
                resumeDevice = true;
              };
            };

            root = {
              size = "100%";
              content = {
                type = "btrfs";
                extraArgs = [ "-f" "-O block-group-tree" ];
                mountpoint = "/";
                # https://btrfs.readthedocs.io/en/latest/ch-mount-options.html
                mountOptions = [
                  "noatime"
                  "nodatacow"
                  "nodatasum"
                ];
              };
            };
          };
        };
      };
    };
  };
}
