{ config, pkgs, ... }:
{
  users.users.yanis = {
    isNormalUser = true;
    home = "/home/yanis";
    description = "Yanis Mammar";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "dialout"
    ];
  };

  programs.zsh.enable = true;
  environment.pathsToLink = [ "/share/zsh" ];
  environment.variables = {
    SHELL = "${pkgs.zsh}/bin/zsh";
  };
}
