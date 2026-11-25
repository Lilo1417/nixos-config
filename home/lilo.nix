{ config, pkgs, ... }:
{
  home.username = "lilo";
  home.homeDirectory = "/home/lilo";
  home.stateVersion = "26.05";

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };


  home.packages = with pkgs; [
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
