{ config, pkgs, ... }:
{
  imports = [ ./starship.nix ./dotfiles.nix ./monitors.nix ];

  home.username = "lilo";
  home.homeDirectory = "/home/lilo";
  home.stateVersion = "26.05";

  programs.bash.enable = true;
  programs.neovim = {
      enable = true;
      plugins = with pkgs.vimPlugins; [
        cyberdream-nvim
      ];
      extraLuaConfig = ''
        vim.cmd.colorscheme("cyberdream")
      '';
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  services.swaync = {
    enable = true;
  };
  services.awww.enable = true;


  home.packages = with pkgs; [
    (python3.withPackages (ps: with ps; [
      scipy
      numpy
      matplotlib
      pandas
      # pyco2sys
    ]))
    bluetui
    fadein
    thunderbird
    sshfs
    godot
    localsend
    discord
    r2modman
    pwvucontrol
    iwd
    unzip
    jabref
    yazi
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
    rofi
    quickshell
    ghostty
    firefox
  ];
}

