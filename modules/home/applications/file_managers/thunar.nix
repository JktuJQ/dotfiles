{ config, pkgs, ... }:
{
  home.packages = with pkgs; [ thunar ];

  xdg.configFile."Thunar/uca.xml".text = /* xml */ ''
    <?xml version="1.0" encoding="UTF-8"?>
    <actions>
      <action>
        <icon>utilities-terminal</icon>
        <name>Open Terminal Here</name>
        <unique-id>1712345678901234-1</unique-id>
        <command>${config.home.sessionVariables.TERMINAL} --directory %f</command>
        <description>Open a terminal in the selected directory</description>
        <patterns>*</patterns>
        <directories/>
      </action>
    </actions>
  '';

  xdg.mimeApps.defaultApplications."inode/directory" = [ "thunar.desktop" ];
  home.sessionVariables.FILE_MANAGER = "thunar";
}
