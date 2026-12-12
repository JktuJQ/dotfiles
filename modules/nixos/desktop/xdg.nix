{ config, pkgs, ... }:
let
  fileManager = config.home-manager.users.jktujq.home.sessionVariables.FILE_MANAGER;
in
{
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.${fileManager}
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [
        fileManager
        "gtk"
      ];
    };
  };
}
