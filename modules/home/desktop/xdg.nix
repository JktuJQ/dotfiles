{ config, pkgs, ... }:
{
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };
  xdg.mimeApps = {
    enable = true;
    defaultApplications."inode/directory" = [
      "${config.home.sessionVariables.FILE_MANAGER}.desktop"
    ];
  };
}
