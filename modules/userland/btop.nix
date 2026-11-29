{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.hardware;
  btop = pkgs.btop.override {
    cudaSupport = lib.elem "nvidia" cfg.gpu;
    rocmSupport = lib.elem "amd" cfg.gpu;
  };
in
{
  environment.systemPackages = [ btop ];
  # HACK: show intel gpu.
  # https://github.com/aristocratos/btop/issues/1040
  security.wrappers.btop = lib.mkIf (lib.elem "intel" cfg.gpu) {
    permissions = "u=rx,g=rx,o=";
    owner = "root";
    group = "rapl";
    source = "${btop}/bin/btop";
    capabilities = "cap_perfmon+ep";
  };
}
