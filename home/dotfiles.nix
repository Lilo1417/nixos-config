{ ... }: {
  xdg.configFile = {
    "hypr/hyprland.lua".source = ../dotfiles/hypr/hyprland.lua;
    "quickshell".source = ../dotfiles/quickshell;
    "matugen".source = ../dotfiles/matugen;
    "wleave".source = ../dotfiles/wleave;
  };
}
