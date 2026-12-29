{ config, pkgs, inputs, ... }:

{
  imports =
    [
      inputs.septabee.nixosModules.default
    ];

  programs.septabee = {
    enable = true;
    wayland-deps = true;
    version = "latest";
    offline = true;
  };
  
  environment.systemPackages = with pkgs; [
    cava # music visualizer
    cmatrix # funny hackerman 
    discord # ...
    fastfetch # because ofc
    hyfetch # transfetch
    kdePackages.kolourpaint # mspaint
    nicotine-plus # music downloading
    onlyoffice-desktopeditors # office
    picard # music organizer
    pipes # funny pipes
    strawberry # music player
    spotify # music
    spotdl # torrent
    supersonic # navidrome
    vesktop # discord
  ];
}
