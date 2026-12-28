{ config, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./dev.nix
      ./apps.nix
      ./games.nix
      ./steam.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "jsbox";
  networking.networkmanager.enable = true;
  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_CA.UTF-8";

  #services.xserver.enable = true;
  #services.xserver.libinput.enable = false;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  services.displayManager.dms-greeter = {
    enable = true;
    compositor = {
      name = "niri";
      customConfig = ''
      '';
    };
    configHome = "/home/jsong";
    configFiles = [
      "/home/jsong/.config/DankMaterialShell/settings.json"
    ];
    logs = {
      save = true; 
      path = "/tmp/dms-greeter.log";
    };
    quickshell.package = pkgs.quickshell;
  };

  users.users."jsong" = {
    isNormalUser = true;
    description = "Joanne Song";
    extraGroups = [ "networkmanager" "wheel" "sudo" ];
    shell = pkgs.fish;
  };


  nix.package = pkgs.lixPackageSets.stable.lix;
  services.printing.enable = true;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.libinput.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.playerctld.enable = true;
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings.General = {
      Experimental = true;
      FastConnectable = true;
    };
    settings.Policy.AutoEnable = true;
  };
  
  nixpkgs.config.allowUnfree = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  programs.nix-ld.enable = true;
  services.flatpak.enable = true;

  
  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 16*1024;
  }];

  fonts.packages = with pkgs; [
    nerd-fonts.fira-mono
    nerd-fonts.fira-code
  ];

  xdg.mime = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "org.gnome.Nautilus.desktop" ];
    };
  };
  programs = {
    dms-shell.enable = true;
    dms-shell.systemd.enable = true;
    firefox.enable = true;
    fish.enable = true;
    git = {
      enable = true;
      config = [
        { user.email = "song.johan.2007@gmail.com"; }
        { user.name = "jsdev"; }
      ];
    };
    niri.enable = true;
    nh = {
      enable = true;
      flake = "/home/jsong/nixos";
    };
    obs-studio.enable = true;
  };
  services.tailscale.enable = true;
  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;
    trustedInterfaces = [ config.services.tailscale.interfaceName ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };
  environment.systemPackages = with pkgs; [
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
    ffmpeg # encoder
    gparted # login daemon
    greetd # disk partition tool
    kitty # main terminal
    nautilus # file explorer
    playerctl # media playing util
    proton-vpn # vpn
    qt6.qtimageformats # for nautilus
    starship # terminal prompt
    udiskie # disk mounting util
    unzip # unzip util 
    vidcutter # vid cutter
    vlc # vid player
    wev # for wayland
    wezterm # alternate terminal
    xwayland-satellite # oldPkgs.xwayland-satellite
  ];
  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.05"; #Don't Touch
}
