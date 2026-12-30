# topology

A nix flake that outputs my OS configurations.
Mostly following the [dendritic](https://github.com/mightyiam/dendritic) pattern using [flake-parts](https://flake.parts) as my top level configuration and entry point.

Evaluate: `nix flake check`\
Format: `nix fmt .` (uses alejandra)


## Bootstrapping a new NixOS
- Flash the following ISO image to a USB drive and boot from it:  
  `nix build .#nixosConfigurations.installer.config.system.build.isoImage`
- SSH in from any other topology host
- Partition, format, and mount the disk of the new machine:  
`sudo disko --mode destroy,format,mount --flake .#hostname`
- Create the host age key on the mounted target:
  ```sh
  sudo install -d -m 0700 /mnt/etc/age
  sudo rage-keygen --pq -o /mnt/etc/age/host.key
  sudo chmod 0600 /mnt/etc/age/host.key
  ```
  Leave `host.key` on the target. Add only its public key under `<hostname>.host.age` in `modules/keys.nix` and list it for `secrets/password-hash.age` in `agenix-rules.nix`.
- From an existing machine, run `agenix -r -i /path/to/personal-age-key` so the new host can decrypt the password hash during install.
- Copy the nixos-facter report to the new host directory:  
`sudo nixos-facter > ./modules/hosts/hostname/facter.json`
- `sudo nixos-install --flake .#hostname`
