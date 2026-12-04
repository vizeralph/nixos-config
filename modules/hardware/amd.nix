{ config, lib, ... }:
let
  cfg = config.modules.hardware;
in
{
  config = lib.mkMerge [
    (lib.mkIf (lib.elem "amd" cfg.cpu) { hardware.cpu.amd.updateMicrocode = true; })

    (lib.mkIf (lib.elem "amd" cfg.gpu) { hardware.amdgpu.opencl.enable = true; })
  ];
}
