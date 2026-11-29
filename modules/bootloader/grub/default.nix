{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.bootloader;
in
{
  # FIXME: GRUB_DISABLE_SUBMENU=y.
  config.boot.loader.grub = lib.mkIf (cfg.type == "grub") {
    default = "saved";
    device = "nodev";
    efiSupport = true;
    extraFiles."theme/icons/nixos.png" = ./nixos.png;
    splashImage = null;
    theme = pkgs.fetchFromGitHub {
      owner = "Jacksaur";
      repo = "CRT-Amber-GRUB-Theme";
      rev = "91c376037d6fe2eb62b82cb5f7b5148438c8ed77";
      hash = "sha256-ATm0b9e3Qcv42E5CQYB7Umc8NpWw90QdjJmArOKbmaY=";
    };
  };
}
