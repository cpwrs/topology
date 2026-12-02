let
  agents = {pkgs, ...}: {
    users.users.carson.packages = [
      pkgs.opencode
      pkgs.codex
    ];

    hjem.users.carson = {
      files.".codex/AGENTS.md" = {
        clobber = true;
        source = ./AGENTS.md;
      };
      xdg.config.files = {
        "opencode/AGENTS.md" = {
          clobber = true;
          source = ./AGENTS.md;
        };
      };
    };
  };
in {
  flake.modules.nixos.carson = agents;
  flake.modules.darwin.carson = agents;
}
