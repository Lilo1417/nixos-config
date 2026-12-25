{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      ./nvidia.nix
      ../../modules/common.nix
      ../../modules/desktop-env.nix
      ../../modules/shell.nix
      ../../modules/firefox.nix
      ../../modules/webapps.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;
  system.stateVersion = "26.05";


  networking.hostName = "desktop";
  networking.networkmanager.enable = true;
  networking.firewall = {
    allowedUDPPorts = [ 5055 5056 5058 27000 27001 27002 47777 ];
    # or ranges:
    # allowedUDPPortRanges = [ { from = 27000; to = 27002; } ];
    interfaces."enp6s0f3u1c2".allowedTCPPorts = [ 5900 ];
  };

  home-manager = {
    useGlobalPkgs = true;
    backupFileExtension = "backup";
    users.lilo.imports = [ ../../home/lilo.nix ./home.nix ];
  };


}

