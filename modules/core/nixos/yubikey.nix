{self, ...}: {
  flake.modules.nixos.core = {pkgs, ...}: {
    services.udev.packages = [pkgs.libfido2];
    services.yubikey-agent = {
      enable = true;
      package = pkgs.callPackage "${self}/packages/yubikey-agent.nix" {};
    };
    environment.systemPackages = [
      (pkgs.callPackage "${self}/packages/yubikey-agent.nix" {})
      pkgs.yubikey-manager
      pkgs.libfido2
    ];
  };
}
