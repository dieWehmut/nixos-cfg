{ config, lib, ... }:

{
  options.Funktion.modules.nix.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Funktion: Enable Nix command and flakes support.";
  };

  config = lib.mkIf config.Funktion.modules.nix.enable {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
