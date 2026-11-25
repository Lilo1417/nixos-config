{ pkgs, ... }:
{
  programs.hyprland.enable = true;
  security.pam.services.quickshell = {};

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.displayManager.defaultSession = "hyprland";

  hardware.graphics.enable = true;
  security.rtkit.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  hardware.bluetooth.enable = true;


  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };


  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/config/nixos-config#nixbox";
  };
  environment.systemPackages = with pkgs; [
    starship
    wleave
    quickshell
    matugen
    swaync
  ];


  programs.starship = {
    enable = true;
    settings = {
      directory = {
	truncation_length = 0;
	truncate_to_repo = false;

	style = "bold blue";
	before_repo_root_style = "bold blue";
	repo_root_style = "bold green";

	repo_root_format = "[$before_root_path]($before_repo_root_style)[$repo_root]($repo_root_style)[$path]($repo_root_style)[$readonly]($read_only_style) ";

      };
      add_newline = false;
      character = {
        success_symbol = "[->](bold green)";
        error_symbol = "[->](bold red)";
      };
      nix_shell = {
        symbol = " ";
	format = "via [$symbol$state]($style) ";
      };
    };
  };
}
