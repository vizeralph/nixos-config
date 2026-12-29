{ config, lib, ... }:
let
  cfg = config.modules.hardware;
in
{
  hardware = {
    amdgpu.opencl.enable = lib.mkIf (lib.elem "amd" cfg.gpu) true;
    cpu.amd.updateMicrocode = lib.mkIf (lib.elem "amd" cfg.cpu) true;
  };
}
