{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.davinci-resolve
    pkgs.gimp
    pkgs.krita
    pkgs.obs-studio
  ];
  nixpkgs.config.allowUnfreePackages = [ "davinci-resolve" ];
  programs.onlyoffice.enable = true;
}
