{self, ...}: let
  agents = {
    config,
    pkgs,
    ...
  }: {
    users.users.carson.packages = [
      pkgs.opencode
      pkgs.codex
    ];

    age.secrets.kagi-api-key = {
      file = "${self}/secrets/kagi-api-key.age";
      owner = "carson";
      mode = "0400";
    };

    hjem.users.carson = {
      files.".codex/AGENTS.md" = {
        clobber = true;
        source = ./AGENTS.md;
      };
      xdg.config.files = {
        "opencode/AGENTS.md" = {
          clobber = true;
          text =
            builtins.readFile ./AGENTS.md
            + ''

              - Use the Kagi MCP for web search.
            '';
        };
        "opencode/opencode.jsonc" = {
          clobber = true;
          text = builtins.toJSON {
            "$schema" = "https://opencode.ai/config.json";
            plugins = ["@leohenon/opencode-vim-plugin@0.2.1"];
            websearch = false;
            mcp.servers.kagi = {
              type = "remote";
              url = "https://mcp.kagi.com/mcp";
              oauth = false;
              headers.Authorization = "Bearer {file:${config.age.secrets.kagi-api-key.path}}";
            };
          };
        };
      };
    };
  };
in {
  flake.modules.nixos.carson = agents;
  flake.modules.darwin.carson = agents;
}
