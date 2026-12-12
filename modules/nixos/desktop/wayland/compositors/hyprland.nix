{ config, ... }:
{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  xdg.portal.config.hyprland = {
    default = [
      "hyprland"
      "gtk"
    ];
    inherit (config.xdg.portal.config.common) "org.freedesktop.impl.portal.FileChooser";
  };
}
