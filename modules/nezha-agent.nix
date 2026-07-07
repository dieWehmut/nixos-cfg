{ config, lib, pkgs, ... }:

let
  cfg = config.Funktion.modules.nezha-agent;
in
{
  options.Funktion.modules.nezha-agent = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Funktion: Enable Nezha Agent.";
    };

    configFile = lib.mkOption {
      type = lib.types.str;
      default = "/var/lib/nezha-agent/config.yml";
      description = "Path to the Nezha Agent config file.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      nezha-agent
    ];

    systemd.services.nezha-agent = {
      description = "Nezha Agent";
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        Type = "simple";
        ExecStartPre = "${pkgs.coreutils}/bin/test -r ${cfg.configFile}";
        ExecStart = "${lib.getExe pkgs.nezha-agent} -c ${cfg.configFile}";
        Restart = "always";
        RestartSec = "10s";
        StateDirectory = "nezha-agent";
      };
    };
  };
}
