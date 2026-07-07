{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    nodejs_24
    vim
  ];
}
