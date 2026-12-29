{ config, lib, ... }:
let
  cfg = config.modules.bootloader;
in
{
  imports = [ ./grub ];

  options.modules.bootloader = {
    type = lib.mkOption {
      type = lib.types.enum [
        "grub"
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
      systemd-boot.enable = cfg.type == "systemd-boot";
      timeout = 1;
    };
  };
}
