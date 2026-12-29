{lib, ...}: {
  flake.modules.nixos.core = {pkgs, ...}: {
    services.udev.packages = [pkgs.libfido2];
    programs.gnupg.agent.pinentryPackage = pkgs.pinentry-qt;
    services.yubikey-agent.enable = true;
    environment.systemPackages = [
      pkgs.yubikey-agent
      pkgs.yubikey-manager
      pkgs.libfido2
    ];
  };

  flake.modules.darwin.core = {pkgs, ...}: let
    socket = "$HOME/.ssh/yubikey-agent.sock";
  in {
    environment.systemPackages = [
      pkgs.yubikey-agent
      pkgs.yubikey-manager
      pkgs.libfido2
    ];

    launchd.user.agents.yubikey-agent = {
      script = ''
        umask 077
        exec ${lib.getExe pkgs.yubikey-agent} -l "${socket}"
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
