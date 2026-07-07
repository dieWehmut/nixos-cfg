{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "nixos";

  Funktion.modules = {
    cli-tools.enable = true;
    docker.enable = true;
    gh.enable = true;
    nezha-agent.enable = true;
    nix.enable = true;
  };

  users.users.diewehmut = {
    isNormalUser = true;
    description = "diewehmut";
    extraGroups = [
      "docker"
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [ ];
  };

  system.stateVersion = "26.05";
}
