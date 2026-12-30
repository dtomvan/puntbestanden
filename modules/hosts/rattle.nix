{ self, ... }:
{
  hosts.optiplexmicro3020 = {
    description = "Dell Optiplex I got for cheap";
    system = "x86_64-linux";
    users = [ "tomvd" ];
    mainDisk = "/dev/disk/by-id/0x5002538d00000000-part3";
    sshPubkey.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGSBoKxq/tt64N4XjV9VnVpkpoBUQCMSBcR5qmvKdaTY tomvd@optiplex";
    networking = {
      hostName = "rattle";
      wireguard = {
        enable = true;
        ips = [
          "10.0.0.7/32"
          "fd42:42:42:42::7/128"
        ];
      };
    };
  };

  flake.modules = {
    nixos."hosts-rattle" =
      { lib, ... }:
      {
        imports = builtins.attrValues {
          inherit (self.modules.nixos)
            disko
            profiles-base
	    hardware-ssd
            ;
        };

        environment.stub-ld.enable = false;

        system.stateVersion = "27.05";
      };

    homeManager."tomvd@rattle" = {
      imports = builtins.attrValues {
        inherit (self.modules.homeManager)
          profiles-base
          ;
      };

      home.stateVersion = "27.05";
    };

    maid."tomvd@rattle" = {
      imports = builtins.attrValues {
        inherit (self.modules.maid)
          ;
      };
    };
  };
}
