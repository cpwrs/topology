# topology

A nix flake that outputs my OS configurations.
Mostly following the [dendritic](https://github.com/mightyiam/dendritic) pattern using [flake-parts](https://flake.parts) as my top level configuration and entry point.


## Bootstrapping a new NixOS
- Flash the following ISO image to a USB drive and boot from it:  
  `nix build .#nixosConfigurations.installer.config.system.build.isoImage`
- SSH in from any other topology host
- Partition, format, and mount the disk of the new machine:  
`sudo disko --mode destroy,format,mount --flake .#hostname`
- Generate the host SSH key in the mounted filesystem, add its public key to `modules/keys.nix`, and list it as a recipient for `secrets/password-hash.age` in `agenix-rules.nix`. The host needs its private key before install because the login hash is encrypted and root has no password.
- Rekey all age secrets from an existing topology host: `agenix -r`
- Copy the nixos-facter report to the new host directory:  
`sudo nixos-facter > ./modules/hosts/hostname/facter.json`
- `sudo nixos-install --flake .#hostname`
