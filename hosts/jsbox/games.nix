{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    gale # balala modder
    gamescope # steam fixer
    heroic # epic & gog
    lumafly # hollow knight
    olympus # celeste
    prismlauncher # minecraft
    tetrio-desktop # tetrio
  ];
}
