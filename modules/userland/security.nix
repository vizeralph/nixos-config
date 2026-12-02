{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.bitwarden-desktop
    pkgs.keepassxc
    pkgs.proton-vpn
  ];
}
