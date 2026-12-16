{ config, ... }:
{
  programs.rclone = {
    enable = true;
    remotes = {
      school = {
        config = {
          type = "onedrive";
          drive_id = "b!fQ0pC47ZVkml_cdgqHmZomOTLxLSEGFKtwqB22NWVx0YL_R5F8AOSInnCITBk9zt";
          drive_type = "business";
        };
        # rclone refreshes the token automatically so we keep it in a writeable location
        # fixme: make this cleaner
        secrets = {
          token = "${config.home.homeDirectory}/nixcfg/keys/rclone/onedrive-school.auth";
        };
        mounts."Documents" = {
          enable = true;
          mountPoint = "/home/hannah/onedrive";
        };
      };
    };

  };

}
