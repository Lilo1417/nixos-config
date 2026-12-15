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

  home-manager = {
    useGlobalPkgs = true;
    backupFileExtension = "backup";
    users.lilo.imports = [ ../../home/lilo.nix ./home.nix ];
  };
}

