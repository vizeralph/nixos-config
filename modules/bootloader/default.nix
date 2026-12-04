{ config, lib, ... }:
let
  cfg = config.modules.bootloader;
in
{
  imports = [
    ./grub

    ./refind.nix
  ];

  options.modules.bootloader = {
    type = lib.mkOption {
      type = lib.types.enum [
        "grub"
        "refind"
        "systemd-boot"
      ];
      default = "systemd-boot";
    };
    verbose = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };

  config.boot = {
    consoleLogLevel = lib.mkIf (!cfg.verbose) 3;
    kernelParams = lib.optionals (!cfg.verbose) [ "quiet" ];
    loader = {
      efi.canTouchEfiVariables = !config.boot.loader.grub.efiInstallAsRemovable;
      grub.enable = cfg.type == "grub";
      systemd-boot.enable = cfg.type == "systemd-boot";
      timeout = 1;
    };
  };
}
