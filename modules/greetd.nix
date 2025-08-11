{ config, pkgs, lib, ... }:
{
  services.xserver.displayManager.startx.enable = true;

  services.greetd = {
    enable = true;
    package = pkgs.greetd.greetd;
    restart = true;
    settings = {
      default_session = {
        command = lib.mkDefault "${pkgs.greetd.tuigreet}/bin/tuigreet -t -r --asterisks --remember-session";
        user = "greeter";
      };
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "null"; # no tty spam
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };
}
