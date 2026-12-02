let
  pi = {
    config,
    pkgs,
    ...
  }: {
    users.users.carson.packages = [pkgs.pi-coding-agent];

    hjem.users.carson = {
      environment.sessionVariables.PI_CODING_AGENT_DIR = "${config.hjem.users.carson.xdg.config.directory}/pi";
      xdg.config.files = {
        "pi/AGENTS.md" = {
          clobber = true;
          source = ../AGENTS.md;
        };
        "pi/extensions/command-status.ts" = {
          clobber = true;
          source = ./extensions/command-status.ts;
        };
        "pi/themes/americano.json" = {
          clobber = true;
          source = ./themes/americano.json;
        };
      };
    };
  };
in {
  flake.modules.nixos.carson = pi;
  flake.modules.darwin.carson = pi;
}
