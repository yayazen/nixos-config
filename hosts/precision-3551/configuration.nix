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

  system.stateVersion = "26.05";
}
