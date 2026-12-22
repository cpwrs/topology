{
  flake.modules.nixos.core = {
    services.openssh = {
      enable = true;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
    };
  };

  flake.modules.darwin.core = {pkgs, ...}: {
    services.openssh = {
      enable = true;
      extraConfig = ''
        PermitRootLogin no
        PasswordAuthentication no
        KbdInteractiveAuthentication no
      '';
    };
    environment.systemPackages = [pkgs.openssh];
  };
}
