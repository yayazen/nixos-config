{ config, pkgs, ... }:
{
  imports = [
    ./greetd.nix
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  security.pam.services.hyprlock = { }; # needed for hyprlock login

  services.greetd.settings.default_session.command = ''
    ${pkgs.greetd.tuigreet}/bin/tuigreet -t -r --asterisks --remember-session --cmd uwsm start -- hyprland-uwsm.desktop
  '';

  services.libinput.enable = true; # input devices wayland
}
