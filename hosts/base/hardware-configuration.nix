{
  config,
  lib,
  modulesPath,
  ...
}: {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];
  boot.supportedFilesystems = [ "btrfs" ];
  boot.initrd.availableKernelModules = ["nvme" "xhci_pci" "usbhid" "usb_storage" "sd_mod"];
  boot.initrd.kernelModules = [ "amdgpu" ];
  boot.kernelModules = ["btusb"];
  boot.extraModulePackages = [];

fileSystems."/" = {
  device = "/dev/nvme0n1p2"; # lub "/dev/disk/by-uuid/TWOJE-UUID"
  fsType = "btrfs";
  options = [ "subvol=@root" "compress=zstd" "noatime" ];
};

fileSystems."/nix" = {
  device = "/dev/nvme0n1p2";
  fsType = "btrfs";
  neededForBoot = true;
  options = [ "subvol=@nix" "compress=zstd" "noatime" ];
};

fileSystems."/home" = {
  device = "/dev/nvme0n1p2";
  fsType = "btrfs";
  options = [ "subvol=@home" "compress=zstd" ];
};

fileSystems."/boot" = {
  device = "/dev/nvme0n1p1";
  fsType = "vfat";
  options = [ "fmask=0022" "dmask=0022" ];
};
  swapDevices = [];


  networking.useDHCP = lib.mkDefault true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
