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
  hardware = {
    cpu.intel.updateMicrocode = lib.mkIf (lib.elem "intel" cfg.cpu) true;
    graphics.extraPackages = lib.optionals (lib.elem "intel" cfg.gpu) [
      pkgs.intel-compute-runtime
      pkgs.intel-media-driver
      pkgs.vpl-gpu-rt
    ];
  };
}
