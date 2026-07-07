{ config, lib, pkgs, ... }:

{
  options.Funktion.modules.docker.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Funktion: Enable Docker.";
  };

  config = lib.mkIf config.Funktion.modules.docker.enable {
    virtualisation.docker.enable = true;

    environment.systemPackages = with pkgs; [
      docker
    ];
  };
}
