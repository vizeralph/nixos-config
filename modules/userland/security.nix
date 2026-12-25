{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.bitwarden-desktop
    pkgs.keepassxc
    # HACK: fix pname mismatch.
    # https://github.com/NixOS/nixpkgs/issues/607228
    (pkgs.proton-vpn.overrideAttrs { dontCheckPythonMetadata = true; })
  ];
}
