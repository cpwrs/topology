{
  self,
  inputs,
  ...
}: {
  flake.modules.darwin.carson = {
    imports = [inputs.hjem.darwinModules.default];
    hjem.users.carson.enable = true;
    users.knownUsers = ["carson"];
    users.users.carson = {
      home = "/Users/carson";
      isHidden = false;
      uid = 501;
      openssh.authorizedKeys.keys = builtins.attrValues self.keys.yubikeys.ssh;
    };
  };

  flake.modules.nixos.carson = {config, ...}: {
    imports = [inputs.hjem.nixosModules.default];

    age.secrets.password.file = "${self}/secrets/password-hash.age";
    hjem.users.carson.enable = true;
    users.users.carson = {
      isNormalUser = true;
      extraGroups = ["wheel"];
      hashedPasswordFile = config.age.secrets.password.path;
      openssh.authorizedKeys.keys = builtins.attrValues self.keys.yubikeys.ssh;
    };
  };
}
