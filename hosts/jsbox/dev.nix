{ config, pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
    appimage-run # appimage helper (for olympus mainly)
    dotnet-sdk # .net
    gcc # c
    godot # godot
    jdk # java
    love # lua love2d
    lmms # music
    mono # .net
    neovim # nvim
    nodejs # nodejs
    python314 # python
    rustup # rust
    vscode-fhs # vscode
  ];
}
