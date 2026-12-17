{
  services.hypridle = {
    enable = true;

    settings = {
      general = {
        lock_cmd = /* bash */ ''pgrep -u "$(id -u)" -x hyprlock >/dev/null || { hyprctl switchxkblayout all 0; exec hyprlock; }'';
        before_sleep_cmd = "loginctl lock-session";
        inhibit_sleep = 3;
        ignore_dbus_inhibit = false;
      };

      listener = [
        {
          timeout = 600;
          on-timeout = /* bash */ ''hyprctl dispatch 'hl.dsp.dpms({ action = "disable" })' '';
          on-resume = /* bash */ ''hyprctl dispatch 'hl.dsp.dpms({ action = "enable" })' '';
        }
        {
          timeout = 900;
          on-timeout = "loginctl lock-session";
        }
      ];
    };
  };
}
