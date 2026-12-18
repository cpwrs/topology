let
  inherit ((import ./modules/keys.nix).flake.keys) air toaster;
  publicKeys = [
    air.carson.age
    air.host.age
    toaster.carson.age
    toaster.host.age
  ];
in {
  "secrets/password-hash.age".publicKeys = publicKeys;
  "secrets/kagi-api-key.age".publicKeys = publicKeys;
}
