{ config, lib, pkgs, ... }:

{
  options.Funktion.modules.gh.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Funktion: Enable GitHub CLI.";
  };

  config = lib.mkIf config.Funktion.modules.gh.enable {
    environment.systemPackages = with pkgs; [
      gh
    ];
  };
}
