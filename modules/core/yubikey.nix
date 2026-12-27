{self, ...}: let
  yubikeyAgent = pkgs: pkgs.callPackage "${self}/packages/yubikey-agent.nix" {};
in {
  flake.modules.nixos.core = {pkgs, ...}: {
    services.udev.packages = [pkgs.libfido2];
    programs.gnupg.agent.pinentryPackage = pkgs.pinentry-qt;
    services.yubikey-agent = {
      enable = true;
      package = yubikeyAgent pkgs;
    };
    environment.systemPackages = [
      (yubikeyAgent pkgs)
      pkgs.yubikey-manager
      pkgs.libfido2
    ];
  };

  flake.modules.darwin.core = {pkgs, ...}: let
    agent = yubikeyAgent pkgs;
    socket = "$HOME/.ssh/yubikey-agent.sock";
  in {
    environment.systemPackages = [
      agent
      pkgs.yubikey-manager
      pkgs.libfido2
    ];

    launchd.user.agents.yubikey-agent = {
      script = ''
        umask 077
        exec ${agent}/bin/yubikey-agent -l "${socket}"
      '';
      serviceConfig = {
        KeepAlive = true;
        LimitLoadToSessionType = "Aqua";
      };
    };

    environment.extraInit = ''
      export SSH_AUTH_SOCK="${socket}"
    '';
  };
}
