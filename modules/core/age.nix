{inputs, ...}: let
  age-config = {pkgs, ...}: {
    age.identityPaths = ["/etc/age/host.key"];
    age.ageBin = "${pkgs.rage}/bin/rage";
  };
in {
  flake.modules.nixos.core.imports = [
    age-config
    inputs.agenix.nixosModules.default
  ];
  flake.modules.darwin.core.imports = [
    age-config
    inputs.agenix.darwinModules.age
  ];
}
