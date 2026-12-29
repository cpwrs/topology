let
  inherit ((import ./modules/keys.nix).flake.keys.age) carson host;
  publicKeys = [
    carson.air
    host.air
    carson.toaster
    host.toaster
  ];
in {
  "secrets/password-hash.age".publicKeys = publicKeys;
  "secrets/kagi-api-key.age".publicKeys = publicKeys;
}
