{ ... }:

{
  disko.devices.disk.main = {
    type = "disk";

    device =
      "/dev/disk/by-id/ata-KINGSTON_SA400M8240G_50026B7683D2E578";

    content = {
      type = "gpt";

      partitions = {
        ESP = {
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
          size = "10G";

          content = {
            type = "swap";
            resumeDevice = true;
          };
        };

        root = {
          size = "100%";

          content = {
            type = "btrfs";
            extraArgs = [ "-f" ];

            subvolumes = {
              "/root" = {
                mountpoint = "/";
                mountOptions = [ "compress=zstd" ];
              };

              "/home" = {
                mountpoint = "/home";
                mountOptions = [ "compress=zstd" ];
              };

              "/nix" = {
                mountpoint = "/nix";
                mountOptions = [
                  "compress=zstd"
                  "noatime"
                ];
              };
            };
          };
        };
      };
    };
  };
}