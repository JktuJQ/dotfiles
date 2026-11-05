{ pkgs, ... }:
{
  services.printing.enable = true;

  services.printing.drivers = with pkgs; [
    brlaser
    brgenml1lpr
    brgenml1cupswrapper
  ];
}
