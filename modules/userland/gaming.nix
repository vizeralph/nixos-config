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
  boot.kernelModules = [ "ntsync" ];
  environment.systemPackages = [
    pkgs.heroic
    pkgs.moonlight-qt
    pkgs.osu-lazer-bin
    pkgs.prismlauncher
    pkgs.protonplus
  ];
  nixpkgs.config.allowUnfreePackages = [
    "osu-lazer-bin"
    "steam"
    "steam-unwrapped"
  ]
  ++ lib.optionals (lib.elem "nvidia" cfg.gpu) [
    "cccl"
    "cuda_crt"
    "cuda_cudart"
    "cuda_nvcc"
    "libnvvm"
  ];
  programs.steam.enable = true;
  services.sunshine = {
    autoStart = false;
    enable = true;
    openFirewall = true;
    package = pkgs.sunshine.override { cudaSupport = lib.elem "nvidia" cfg.gpu; };
  };
  users.users.vize.extraGroups = [ "uinput" ];
}
