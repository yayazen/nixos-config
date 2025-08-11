{
  self,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
  ]
  ++ (with { m = self.modulesPath; }; [
    "${m}/profiles/laptop.nix"
    "${m}/users/yanis.nix"
  ]);

  networking.hostName = "nixos";

  boot.initrd.luks.devices = {
    crypted = {
      device = "/dev/disk/by-uuid/dd2577fb-245c-4d23-ab85-d3fec5b0b8db";
      preLVM = true;
      allowDiscards = true;
    };
  };

  #security.sudo = {
  #  enable = true;
  #  wheelNeedsPassword = false;
  #  extraRules = [
  #    {
  #      groups = [ "wheel" ];
  #      commands = [ "ALL" ];
  #    }
  #  ];
  #};

  system.stateVersion = "25.05";
}
