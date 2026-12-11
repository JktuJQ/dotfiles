{
  config,
  lib,
  pkgs,
  ...
}:
let
  fromPath =
    command:
    "${pkgs.writeShellScript "serena-${command}" ''
      exec ${command} "$@"
    ''}";
in
{
  programs.mcp.servers.serena = {
    command = "${pkgs.uv}/bin/uvx";
    args = [
      "--python"
      "${pkgs.python313}/bin/python3"
      "--from"
      "git+https://github.com/oraios/serena"
      "serena"
      "start-mcp-server"
      "--project-from-cwd"
      "--context=codex"
      "--open-web-dashboard=false"
    ];
    startup_timeout_sec = 120;
  };

  home.file.".serena/serena_config.yml" = {
    text = lib.generators.toYAML { } {
      projects = [ ];
      project_serena_folder_location = "${config.home.homeDirectory}/.serena/project-data$projectDir/.serena";
      ls_specific_settings = {
        cpp.ls_path = fromPath "clangd";
        lua.ls_path = fromPath "lua-language-server";
        nix.ls_path = fromPath "nixd";
        rust.ls_path = fromPath "rust-analyzer";
        python_basedpyright.ls_path = fromPath "basedpyright-langserver";
      };
    };
  };
}
