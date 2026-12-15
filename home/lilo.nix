{ config, pkgs, ... }:
{
  imports = [ ./starship.nix ./dotfiles.nix ./monitors.nix ];

  home.username = "lilo";
  home.homeDirectory = "/home/lilo";
  home.stateVersion = "26.05";

  programs.bash.enable = true;

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  services.swaync = {
    enable = true;
  };
  services.awww.enable = true;

  home.packages = with pkgs; [
    gnome-clocks
    wiremix
    nemo
    keepassxc
    hyprshot
    steam
    teams-for-linux
    kitty
    wleave
    quickshell
    matugen
    tree
    github-cli
    tmux
    ripgrep 
    fd 
    eza 
    bat 
    fzf 
    btop 
    jq 
    neovim
    rofi
    quickshell
    ghostty
    firefox
  ];
}
