{ config, pkgs, ... }:
let
  colors = config.lib.stylix.colors.withHashtag;
in
{
  home.packages = with pkgs; [ luciole ];

  xdg.configFile."luciole/colors.toml".source =
    (pkgs.formats.toml { }).generate "luciole-colors.toml"
      {
        colors = with colors; {
          primary = base0D;
          on_primary = base00;
          primary_container = base02;
          on_primary_container = base0D;
          secondary = base0C;
          on_secondary = base00;
          secondary_container = base02;
          on_secondary_container = base0C;
          tertiary = base0E;
          on_tertiary = base00;
          tertiary_container = base02;
          on_tertiary_container = base0E;
          error = base08;
          on_error = base00;
          error_container = base02;
          on_error_container = base08;
          surface = base00;
          surface_container_low = base00;
          surface_container = base01;
          surface_container_high = base02;
          surface_container_highest = base03;
          on_surface = base05;
          on_surface_variant = base04;
          outline_variant = base03;
          hover = base02;
          on_hover = base06;
          shadow = base00;
          scrim = base00;
        };
      };

  xdg.mimeApps.defaultApplications."inode/directory" = [ "dev.noctalia.luciole.desktop" ];
  home.sessionVariables.FILE_MANAGER = "luciole";
}
