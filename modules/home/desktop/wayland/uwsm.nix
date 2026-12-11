{ config, ... }:
{
  xdg.configFile."uwsm/env".text = /* bash */ ''
    source ${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh
  '';
}
