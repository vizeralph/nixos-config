{ inputs, ... }:

{
  imports = [ (inputs.self + "/modules") ];

  nixpkgs.hostPlatform = "x86_64-linux";
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 8 * 1024;
    }
  ];
  system.stateVersion = "26.05";
}
