{ lib, config, ... }:
let
  inherit (lib) mkOption types;

  monitorType = types.submodule {
    options = {
      output = mkOption {
        type = types.str;
        example = "DP-1";
        description = "Port name (DP-1, eDP-1, ...) or desc:<description>.";
      };
      mode = mkOption { type = types.str; default = "preferred"; };
      position = mkOption { type = types.str; default = "auto"; };
      scale = mkOption { type = types.str; default = "1"; };
      transform = mkOption { type = types.nullOr types.int; default = null; };
      disabled = mkOption { type = types.bool; default = false; };
    };
  };

  toLua = m:
    if m.disabled then
      ''hl.monitor({ output = "${m.output}", disabled = true })''
    else
      ''hl.monitor({ output = "${m.output}", mode = "${m.mode}", position = "${m.position}", scale = ${m.scale}${
        lib.optionalString (m.transform != null) ", transform = ${toString m.transform}"
      } })'';
in
{
  options.my.monitors = mkOption {
    type = types.listOf monitorType;
    # fallback for hosts that don't set anything: let Hyprland pick
    default = [ { output = ""; } ];
    description = "Monitors for this host, written to ~/.config/hypr/monitors.lua.";
  };

    config.xdg.configFile."hypr/monitors.lua".text =
    lib.concatMapStringsSep "\n" toLua config.my.monitors + "\n";
}
