{inputs, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: {
    formatter = pkgs.alejandra;

    devShells.default = pkgs.mkShell {
      packages =
        [
          pkgs.nixd
          pkgs.alejandra
          pkgs.rage
          inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
        ]
        ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [pkgs.nixos-facter];
    };
  };
}
