{ pkgs, ... }:

let
  pywalfoxWrapper = pkgs.writeShellScript "pywalfox-wrapper" ''
    exec ${pkgs.pywalfox-native}/bin/pywalfox start
  '';

  pywalfoxHost = pkgs.writeTextDir "lib/mozilla/native-messaging-hosts/pywalfox.json"
    (builtins.toJSON {
      name = "pywalfox";
      description = "Pywalfox native messaging host";
      path = "${pywalfoxWrapper}";
      type = "stdio";
      allowed_extensions = [ "pywalfox@frewacom.org" ];
    });

  addon = slug: {
    installation_mode = "force_installed";
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
  };
in
{
  programs.firefox = {
    enable = true;
    nativeMessagingHosts.packages = [ pywalfoxHost ];
    policies.ExtensionSettings = {
      "pywalfox@frewacom.org" = addon "pywalfox";
      "uBlock0@raymondhill.net" = addon "ublock-origin";
    };
  };

  # provides the `pywalfox update` command
  environment.systemPackages = [ pkgs.pywalfox-native ];
}
