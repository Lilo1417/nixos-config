{ pkgs, ... }:
let
  qobuzLauncher = pkgs.writeShellScript "qobuz-launcher" ''
    mkdir -p "$HOME/.local/share/qobuz-webapp"
    exec ${pkgs.firefox}/bin/firefox \
      --no-remote \
      --profile "$HOME/.local/share/qobuz-webapp" \
      --new-window https://play.qobuz.com/user-library
  '';

  qobuz = pkgs.makeDesktopItem {
    name = "qobuz";
    desktopName = "Qobuz";
    exec = "${qobuzLauncher}";
    icon = "web-browser";
    categories = [ "Network" "Audio" ];
    startupWMClass = "firefox";
  };
in {
  environment.systemPackages = [ qobuz ];
}
