{
  flake.modules.nixos.toaster = {
    hardware.facter.reportPath = ./facter.json;
    services.xserver.videoDrivers = ["nvidia"];
    hardware.nvidia = {
      open = true;
      modesetting.enable = true;
    };
  };
}
