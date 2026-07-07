{ config, lib, pkgs, ... }:

{
  options.Funktion.modules.cli-tools.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Funktion: Enable common CLI tools.";
  };

  config = lib.mkIf config.Funktion.modules.cli-tools.enable {
    environment.systemPackages = with pkgs; [
      tree
      unzip
      wget
    ];
  };
}
