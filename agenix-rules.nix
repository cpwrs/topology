let
  inherit ((import ./modules/keys.nix).flake.keys) air toaster;
in {
  "secrets/password-hash.age".publicKeys = [
    air.carson.age
    air.host.age
    toaster.carson.age
    toaster.host.age
  ];
}
