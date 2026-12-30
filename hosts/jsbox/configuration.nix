{ config, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../common-packages.nix
      ./packages.nix
      ./steam.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "jsbox";
  networking.networkmanager.enable = true;
  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_CA.UTF-8";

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
        { user.email = "joannesong00@gmail.com"; }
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
  ];
  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.05"; #Don't Touch
}
