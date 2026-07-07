{
  description = "My NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      inherit ((import ./utils/files.nix { inherit nixpkgs; })) listNixFiles;
      globals = listNixFiles ./global;
      modules = listNixFiles ./modules;
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = globals ++ modules ++ [
          ./devices/nixos/configuration.nix
        ];
      };

      checks.x86_64-linux.nixosTopLevel = self.nixosConfigurations.nixos.config.system.build.toplevel;
    };
}
