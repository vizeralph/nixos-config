{ lib, ... }:
let
  vendorList =
    vendors:
    lib.mkOption {
      type = lib.types.listOf (lib.types.enum vendors);
      default = [ ];
    };
in
{
  imports = [
    ./amd.nix
    ./intel.nix
    ./nvidia.nix
  ];

  options.modules.hardware = {
    cpu = vendorList [
      "amd"
      "intel"
    ];
    gpu = vendorList [
      "amd"
      "intel"
      "nvidia"
    ];
  };
}
