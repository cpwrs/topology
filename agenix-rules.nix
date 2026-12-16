let
  inherit ((import ./modules/keys.nix).flake.keys) hosts carsons;
in {
  "secrets/password-hash.age".publicKeys =
    builtins.attrValues hosts.ssh ++ builtins.attrValues carsons.ssh;
}
