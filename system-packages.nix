{ config, pkgs, inputs, ... }:
# For users + servers
{
  environment.systemPackages = with pkgs; [
    ffmpeg # audio encoder
    neovim # text editor
    starship # terminal prompt
  ];
}
