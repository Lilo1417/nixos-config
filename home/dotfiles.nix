{ ... }: {
  xdg.configFile = {
    # Hyprland
    "hypr/hyprland.lua".source = ../dotfiles/hypr/hyprland.lua;
    "hypr/config".source = ../dotfiles/hypr/config;
    "hypr/scripts".source = ../dotfiles/hypr/scripts;
    "hypr/backgrounds".source = ../dotfiles/hypr/backgrounds;
    # Rest
    "ghostty/config.ghostty".source = ../dotfiles/ghostty/config.ghostty;
    "matugen".source = ../dotfiles/matugen;
    "qt5ct".source = ../dotfiles/qt5ct;
    "qt6ct".source = ../dotfiles/qt6ct;
    "quickshell".source = ../dotfiles/quickshell;
    "rofi".source = ../dotfiles/rofi;
    "swaync".source = ../dotfiles/swaync;
    "wleave".source = ../dotfiles/wleave;
    "nvim".source = ../dotfiles/nvim;
  };
}
