{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.rtk ];

  programs.codex.hooks = lib.mkIf config.programs.codex.enable {
    PreToolUse = [
      {
        matcher = "^Bash$";
        hooks = [
          {
            type = "command";
            command = "${pkgs.rtk}/bin/rtk hook codex";
          }
        ];
      }
    ];
  };
}
