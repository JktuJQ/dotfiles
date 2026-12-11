{ pkgs, ... }:
{
  home.packages = [ pkgs.curl ];

  home.file.".curlrc".text = /* conf */ ''
    progress-bar
  '';
}
