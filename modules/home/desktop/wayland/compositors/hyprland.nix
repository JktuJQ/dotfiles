{
  config,
  lib,
  ...
}:
let
  colors = config.lib.stylix.colors.withHashtag;

  monitor1 = "eDP-1";
  monitor2 = "HDMI-A-1";

  workspaces = 7;

  lua = lib.generators.mkLuaInline;
  dsp = {
    exec = cmd: lua /* lua */ ''hl.dsp.exec_cmd("${cmd}")'';
    layout = cmd: lua /* lua */ ''hl.dsp.layout("${cmd}")'';
    close = lua /* lua */ "hl.dsp.window.close()";
    kill = lua /* lua */ "hl.dsp.window.kill()";
    float = lua /* lua */ ''hl.dsp.window.float({ action = "toggle" })'';
    fullscreen = lua /* lua */ ''hl.dsp.window.fullscreen({ action = "toggle" })'';
    focusDir = dir: lua /* lua */ ''hl.dsp.focus({ direction = "${dir}" })'';
    moveDir = dir: lua /* lua */ ''hl.dsp.window.move({ direction = "${dir}" })'';
    focusWorkspace = ws: lua /* lua */ ''hl.dsp.focus({ workspace = "${toString ws}" })'';
    moveToWorkspace = ws: lua /* lua */ ''hl.dsp.window.move({ workspace = "${toString ws}" })'';
    drag = lua /* lua */ "hl.dsp.window.drag()";
    resize = lua /* lua */ "hl.dsp.window.resize()";
    resizeRel =
      x: y: lua /* lua */ "hl.dsp.window.resize({ x = ${toString x}, y = ${toString y}, relative = true })";

    curve = { name, points }: {
      _args = [
        name
        {
          type = "bezier";
          inherit points;
        }
      ];
    };
  };

  bind = keys: dispatcher: {
    _args = [
      keys
      dispatcher
    ];
  };
  bindOpts = keys: dispatcher: opts: {
    _args = [
      keys
      dispatcher
      opts
    ];
  };
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;

    configType = "lua";
    settings = {
      monitor = [
        {
          output = monitor1;
          mode = "preferred";
          position = "auto";
          scale = 1;
        }
        {
          output = monitor2;
          mode = "preferred";
          position = "auto";
          scale = 1;
        }
      ];

      config = {
        binds.window_direction_monitor_fallback = false;

        general = {
          gaps_in = 3;
          gaps_out = 2;
          border_size = 2;
          layout = "scrolling";
          no_focus_fallback = true;
          col = {
            active_border = "${colors.base0D}";
            inactive_border = "${colors.base02}";
          };
        };
        scrolling = {
          direction = "down";
          fullscreen_on_one_column = false;
          column_width = 1;
          focus_fit_method = 1;
          wrap_focus = true;
          wrap_swapcol = false;
        };
        decoration = {
          rounding = 12;
          blur = {
            enabled = true;
            size = 5;
            passes = 2;
          };
          active_opacity = 0.9;
          inactive_opacity = 0.88;
          fullscreen_opacity = 1.0;
        };
        misc = {
          force_default_wallpaper = -1;
          disable_hyprland_logo = true;
        };

        input = {
          kb_layout = "us,ru";
          kb_options = "grp:ctrl_shift_toggle";
          follow_mouse = 1;
          touchpad = {
            natural_scroll = true;
            disable_while_typing = false;
            clickfinger_behavior = true;
            tap_to_click = true;
            tap_button_map = "lrm";
          };
          sensitivity = 0;
        };
      };

      curve = [
        (dsp.curve {
          name = "md3_decel";
          points = [
            [
              0.05
              0.7
            ]
            [
              0.1
              1
            ]
          ];
        })
        (dsp.curve {
          name = "easeOutExpo";
          points = [
            [
              0.16
              1
            ]
            [
              0.3
              1
            ]
          ];
        })
        (dsp.curve {
          name = "fluent_decel";
          points = [
            [
              0.1
              1
            ]
            [
              0
              1
            ]
          ];
        })
      ];

      animation = [
        {
          leaf = "windows";
          enabled = true;
          speed = 4;
          bezier = "md3_decel";
          style = "popin 60%";
        }
        {
          leaf = "windowsIn";
          enabled = true;
          speed = 4;
          bezier = "md3_decel";
          style = "popin 60%";
        }
        {
          leaf = "windowsOut";
          enabled = true;
          speed = 4;
          bezier = "md3_decel";
          style = "popin 60%";
        }
        {
          leaf = "windowsMove";
          enabled = true;
          speed = 4;
          bezier = "md3_decel";
        }
        {
          leaf = "border";
          enabled = true;
          speed = 10;
          bezier = "default";
        }
        {
          leaf = "fade";
          enabled = true;
          speed = 3;
          bezier = "md3_decel";
        }
        {
          leaf = "fadeSwitch";
          enabled = true;
          speed = 3;
          bezier = "md3_decel";
        }
        {
          leaf = "workspaces";
          enabled = true;
          speed = 4;
          bezier = "easeOutExpo";
          style = "slide";
        }
        {
          leaf = "workspacesIn";
          enabled = true;
          speed = 4;
          bezier = "easeOutExpo";
          style = "slide";
        }
        {
          leaf = "workspacesOut";
          enabled = true;
          speed = 4;
          bezier = "easeOutExpo";
          style = "slide";
        }
        {
          leaf = "specialWorkspace";
          enabled = true;
          speed = 4;
          bezier = "md3_decel";
          style = "slidefade";
        }
        {
          leaf = "specialWorkspaceIn";
          enabled = true;
          speed = 4;
          bezier = "md3_decel";
          style = "slidefade";
        }
        {
          leaf = "specialWorkspaceOut";
          enabled = true;
          speed = 4;
          bezier = "md3_decel";
          style = "slidefade";
        }
      ];

      layer_rule = [
        {
          match = {
            namespace = "rofi";
          };
          blur = true;
          ignore_alpha = 0.0;
        }
        {
          match = {
            namespace = "logout_dialog";
          };
          blur = true;
        }
      ];

      device = [
        {
          name = "logitech-g102-lightsync-gaming-mouse";
          sensitivity = -0.2;
          accel_profile = "flat";
        }
      ];

      window_rule = [
        {
          match.class = "kitty";
          suppress_event = "maximize";
        }
      ];

      workspace_rule = lib.concatMap (i: [
        {
          workspace = i;
          monitor = monitor1;
        }
        {
          workspace = i + workspaces;
          monitor = monitor2;
        }
      ]) (lib.range 1 workspaces);

      gesture = [
        {
          fingers = 3;
          direction = "vertical";
          action = "scroll_move";
        }
      ];

      bind = [
        (bind "SUPER + Q" dsp.close)
        (bind "SUPER + SHIFT + Q" dsp.kill)
        (bind "SUPER + CTRL + ALT + Q" (dsp.exec "loginctl terminate-user $USER"))

        (bind "SUPER + F" dsp.fullscreen)
        (bind "SUPER + SHIFT + F" dsp.float)

        (bind "SUPER + D" (dsp.layout "consume_or_expel prev"))
        (bind "SUPER + C" (dsp.layout "center"))

        (bind "SUPER + H" (dsp.layout "focus l"))
        (bind "SUPER + L" (dsp.layout "focus r"))
        (bind "SUPER + K" (dsp.layout "focus u"))
        (bind "SUPER + J" (dsp.layout "focus d"))
        (bind "SUPER + SHIFT + H" (dsp.moveDir "l"))
        (bind "SUPER + SHIFT + L" (dsp.moveDir "r"))
        (bind "SUPER + SHIFT + K" (dsp.moveDir "u"))
        (bind "SUPER + SHIFT + J" (dsp.moveDir "d"))

        (bind "SUPER + ALT + K" (dsp.layout "move -col"))
        (bind "SUPER + ALT + J" (dsp.layout "move +col"))
        (bind "SUPER + ALT + SHIFT + K" (dsp.layout "swapcol l"))
        (bind "SUPER + ALT + SHIFT + J" (dsp.layout "swapcol r"))

        (bindOpts "SUPER + CTRL + ALT + K" (dsp.resizeRel 0 (-10)) { repeating = true; })
        (bindOpts "SUPER + CTRL + ALT + J" (dsp.resizeRel 0 10) { repeating = true; })

        (bind "SUPER + left" (dsp.focusWorkspace "r-1"))
        (bind "SUPER + right" (dsp.focusWorkspace "r+1"))

        (bindOpts "SUPER + mouse:272" dsp.drag { mouse = true; })
        (bindOpts "SUPER + mouse:273" dsp.resize { mouse = true; })

        (bind "SUPER + T" (dsp.exec config.home.sessionVariables.TERMINAL))
        (bind "SUPER + B" (dsp.exec config.home.sessionVariables.BROWSER))
        (bind "SUPER + SPACE" (dsp.exec config.home.sessionVariables.LAUNCHER))
        (bind "SUPER + E" (dsp.exec config.home.sessionVariables.FILE_MANAGER))
        (bind "SUPER + escape" (dsp.exec "wlogout"))

        (bind "SUPER + S" (dsp.exec "hyprshot -m output"))
        (bind "SUPER + CTRL + S" (dsp.exec "hyprshot -m window"))
        (bind "SUPER + SHIFT + S" (dsp.exec "hyprshot -m region --clipboard-only --freeze"))
        (bind "SUPER + CTRL + SHIFT + S" (dsp.exec "hyprshot -m region --freeze"))

        (bindOpts "XF86AudioRaiseVolume" (dsp.exec "wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+") {
          repeating = true;
        })
        (bindOpts "XF86AudioLowerVolume" (dsp.exec "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-") {
          repeating = true;
        })
        (bind "XF86AudioMute" (dsp.exec "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
        (bind "XF86AudioMicMute" (dsp.exec "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))

        (bindOpts "XF86MonBrightnessUp" (dsp.exec "brightnessctl set +5%") { repeating = true; })
        (bindOpts "XF86MonBrightnessDown" (dsp.exec "brightnessctl set 5%-") { repeating = true; })
      ];
    };

    extraConfig = /* lua */ ''
      local pairPresets = {
          { 0.80, 0.65, 0.50 },
          { 0.50, 0.65, 0.80 },
      }

      local function resizePair(presets, direction)
          local window = hl.get_active_window()
          local screen = hl.get_active_monitor()
          local layout = window and window.layout
          local row = layout and layout.name == "scrolling" and layout.column
          if not screen or not row or #row.windows ~= 2 then return end

          local left, right = row.windows[1], row.windows[2]
          if left.at.x > right.at.x then left, right = right, left end
          if left.fullscreen ~= 0 or right.fullscreen ~= 0 then return end

          local ratio = left.size.x / (left.size.x + right.size.x)
          local reserved = screen.reserved
          local height = screen.mode.height - reserved.top - reserved.bottom - 14

          for _, preset in ipairs(presets) do
              if (preset - ratio) * direction > 0.005 then
                  local delta = math.floor((ratio - preset) * height + 0.5)
                  hl.dispatch(hl.dsp.window.resize({ window = left, x = delta, y = 0, relative = true }))
                  return
              end
          end
      end
      hl.bind("SUPER + CTRL + ALT + H", function()
          resizePair(pairPresets[1], -1)
      end)
      hl.bind("SUPER + CTRL + ALT + L", function()
          resizePair(pairPresets[2], 1)
      end)

      local monitor = 0
      hl.bind("SUPER + TAB", function()
          monitor = (monitor + 1) % 2
      end)
      hl.bind("SUPER + SHIFT + TAB + A", function()
          local source = hl.get_active_monitor()
          if not source then return end

          local targetName
          if source.name == "${monitor1}" then
              targetName = "${monitor2}"
          elseif source.name == "${monitor2}" then
              targetName = "${monitor1}"
          else
              return
          end

          local target = hl.get_monitor(targetName)
          if not target or not target.active_workspace then return end

          local moves = {}
          for _, window in ipairs(hl.get_windows({ monitor = source, mapped = true })) do
              local workspace = window.workspace
              local destination = target.active_workspace.id
              if workspace and workspace.id >= 1 and workspace.id <= ${toString (2 * workspaces)} then
                  local number = (workspace.id - 1) % ${toString workspaces} + 1
                  destination = number + (targetName == "${monitor2}" and ${toString workspaces} or 0)
              end
              table.insert(moves, { window = window, workspace = destination })
          end

          for _, move in ipairs(moves) do
              hl.dispatch(hl.dsp.window.move({
                  window = move.window,
                  workspace = move.workspace,
                  follow = false,
              }))
          end
      end)
      for i = 1, ${toString workspaces} do
          local num = i

          hl.bind("SUPER + " .. tostring(num), function()
              hl.dispatch(hl.dsp.focus({ workspace = num + ${toString workspaces} * monitor }))
          end)
          hl.bind("SUPER + SHIFT + " .. tostring(num), function()
              hl.dispatch(hl.dsp.window.move({ workspace = num + ${toString workspaces} * monitor }))
          end)
          hl.bind("SUPER + SHIFT + TAB + " .. tostring(num), function()
              local other = (monitor + 1) % 2
              hl.dispatch(hl.dsp.window.move({ workspace = num + ${toString workspaces} * other }))
          end)
      end
    '';
  };

  stylix.targets = {
    gnome.enable = false;
    kde.enable = false;
  };
}
