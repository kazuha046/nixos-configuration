{ pkgs, inputs, ... }:

let
  tg-ws-proxy = inputs.tg-ws-proxy.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  environment.systemPackages = [
    tg-ws-proxy
  ];

  systemd.user.services.tg-ws-proxy = {
    description = "Telegram WS Proxy";

    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "default.target" ];

    serviceConfig = {
      EnvironmentFile = "/etc/tg-ws-proxy.env";
      ExecStart = "${tg-ws-proxy}/bin/tg-ws-proxy --port 1443 --secret \${SECRET}";
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
}
