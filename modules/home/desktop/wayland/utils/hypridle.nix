{
  services.hypridle = {
    enable = true;

    settings = {
      general = {
        lock_cmd = "hyprlock";
        before_sleep_cmd = "hyprlock";
        ignore_dbus_inhibit = false;
      };

      listener = [
        {
          timeout = 300;
          on-timeout = /* bash */ ''hyprctl dispatch 'hl.dsp.dpms({ action = "disable" })' '';
          on-resume = /* bash */ ''hyprctl dispatch 'hl.dsp.dpms({ action = "enable" })' '';
        }
        {
          timeout = 600;
          on-timeout = "hyprlock";
        }
      ];
    };
  };
}
