{ pkgs, ... }:
{
  programs.hyprland.enable = true;
  security.pam.services.quickshell = {};

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.displayManager.defaultSession = "hyprland";

  security.rtkit.enable = true;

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
    rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#desktop";
  };
  environment.systemPackages = with pkgs; [
    starship
    (texlive.combine {
      inherit (texlive)
        scheme-full 
        latexmk        
        latexindent   
        chktex       
        ;
    })
    zathura
  ];


}
