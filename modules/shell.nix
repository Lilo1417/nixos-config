{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    git vim curl wget btop
    (writeShellScriptBind "rebuild" ''
      host="''${1:-$(hostname)}"
      shift || true
      sudo nixos-rebuild switch --flake "$HOME/nixos-config#$host" "$@"
    '')
  ];
}
