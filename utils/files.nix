{ nixpkgs, ... }:

let
  inherit (nixpkgs) lib;
in
{
  listNixFiles =
    path: builtins.filter (file: lib.hasSuffix ".nix" file) (lib.filesystem.listFilesRecursive path);
}
