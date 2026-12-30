{ config, pkgs, inputs, ... }:

{

  imports =
    [
      ./system-packages.nix
    ];

  environment.systemPackages = with pkgs; [
    # System
    brightnessctl # ctl for adjusting brightness
    btop # event viewer
    feh # image viewer
    (
      let
        base = pkgs.appimageTools.defaultFhsEnvArgs;
      in
      pkgs.buildFHSEnv (
        base
        // {
          name = "fhs";
          targetPkgs =
            pkgs:
            (base.targetPkgs pkgs)
            ++ (with pkgs; [
              pkg-config
            ]);
          profile = "export FHS=1";
          runScript = "fish";
          extraOutputsToInstall = [ "dev" ];
        }
      )
    )
    gparted # login daemon
    greetd # disk partition tool
    kitty # terminal
    kitty.terminfo # with color info
    nautilus # file explorer
    playerctl # media playing util
    qt6.qtimageformats # for nautilus
    udiskie # disk mounting util
    unzip # unzip util 
    vlc # vid player
    wev # for wayland
    wezterm # alternate terminal
    xwayland-satellite # oldPkgs.xwayland-satellite

    # Apps
    fastfetch # because ofc
    hyfetch # transfetch
    kdePackages.kolourpaint # mspaint
    onlyoffice-desktopeditors # office
    supersonic # navidrome client
    vesktop # discord

    # Gaming
    gamescope # steam fixer
    heroic # epic & gog
    lumafly # hollow knight mod launcher
    olympus # celeste mod launcher
    prismlauncher # minecraft
    tetrio-desktop # tetrio

    # Development
    appimage-run # appimage helper (for olympus mainly)
    dotnet-sdk # .net
    gcc # c
    godot # godot
    jdk # java
    love # lua/love2d
    lmms # DAW
    mono # .net
    nodejs # nodejs
    python314 # python
    rustup # rust
    vscode-fhs # vscode

    # Cosmetic
    cava # music visualizer
    cmatrix # hackerman larp
    pipes # funny pipes
  ];
}
