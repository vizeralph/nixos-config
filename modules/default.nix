{
  imports = [
    ./bootloader
    ./display-manager/greetd
    ./filesystem
    ./hardware
    ./networking
    ./userland

    ./core.nix
    ./imaging.nix
    ./locale.nix
  ];
}
