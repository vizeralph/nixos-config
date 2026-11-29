{ inputs, pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_latest;
  hardware.bluetooth.enable = true;
  nix = {
    gc = {
      automatic = true;
      dates = "Mon 00:00:00";
      options = "--delete-older-than 7d";
    };
    optimise = {
      automatic = true;
      dates = "Fri 00:00:00";
    };
    settings.experimental-features = [
      "flakes"
      "nix-command"
    ];
  };
  nixpkgs.overlays = [
    (_: prev: {
      stable = import inputs.nixpkgs-stable {
        config = { inherit (prev.config) allowUnfreePackages permittedInsecurePackages; };
        localSystem = { inherit (prev.stdenv.hostPlatform) system; };
      };
    })
  ];
  security.sudo.extraConfig = ''
    Defaults lecture=never
    Defaults env_keep+="EDITOR VISUAL"
  '';
  # HACK: show cpu wattage.
  # https://github.com/aristocratos/btop/issues/1283
  systemd.tmpfiles.rules = [ "z /sys/class/powercap/intel-rapl:0/energy_uj 0440 - rapl - -" ];
  users = {
    groups.rapl.members = [ "vize" ];
    users.vize = {
      extraGroups = [ "wheel" ];
      isNormalUser = true;
    };
  };
}
