{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.hardware;
in
{
  environment.systemPackages = [
    pkgs.davinci-resolve
    pkgs.gimp
    pkgs.krita
    pkgs.libreoffice
  ];
  nixpkgs.config.allowUnfreePackages = [ "davinci-resolve" ];
  programs = {
    obs-studio = {
      enable = true;
      package = pkgs.obs-studio.override { cudaSupport = lib.elem "nvidia" cfg.gpu; };
    };
    onlyoffice.enable = true;
  };
}
