{
  inputs,
  pkgs,
  assetsDir,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  environment.systemPackages = with pkgs; [ home-manager ];

  home-manager = {
    extraSpecialArgs = { inherit assetsDir; };
    backupFileExtension = "backup";
    overwriteBackup = true;
    useGlobalPkgs = true;
    useUserPackages = true;
  };
}
