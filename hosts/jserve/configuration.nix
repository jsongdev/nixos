{ config, pkgs, inputs, ... }:

{
  imports =
    [
      inputs.nix-tmodloader.nixosModules.tmodloader.nix
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "jserve";
  networking.hostId = "bfefec7a";
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.extraPools = [ "poly" ];

  services.zfs.autoScrub = {
    enable = true;
    interval = "monthly";
    pools = [ "poly" ];
  };

  time.timeZone = "America/Toronto";

  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users."jsong" = {
    isNormalUser = true;
    description = "Joanne Song";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  nixpkgs.config.allowUnfree = true;
  
  programs = {
    nh = {
      enable = true;
      flake = "/home/jsong/nixos";
    };
    
    git = {
      enable = true;
      config = [
        { user.email = "song.johan.2007@gmail.com"; }
        { user.name = "jsdev"; }
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    beets
    neovim
  ];

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = true;

  networking.networkmanager.enable = true;
  services.tailscale.enable = true;
  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;
    trustedInterfaces = [ config.services.tailscale.interfaceName ];
    allowedUDPPorts = [ config.services.tailscale.port ];
    allowedTCPPorts = [ 80 443 ];
  };
  systemd.services.tailscaled.serviceConfig.Environment = [ 
    "TS_DEBUG_FIREWALL_MODE=nftables" 
  ];

  services.navidrome = {
    enable = true;
    openFirewall = false;
    settings = {
      Address = "127.0.0.1";
      Port = 4533;
      MusicFolder = "/poly/media/music";
    };
  };
  users.users.navidrome.extraGroups = [ "users" ];

  services.cloudflared = {
    enable = true;
    tunnels = {
      "9d7176df-d7a0-454e-ab77-1482ba0b4e8e" = {
        credentialsFile = "/etc/cloudflared/9d7176df-d7a0-454e-ab77-1482ba0b4e8e.json";
        ingress = {
          "music.jsong.dev" = "http://127.0.0.1:4533";
        };
        default = "http_status:404";
      };
    };
  };

#======================================Games=======================================
services.tmodloader = {
  enable = true;
  servers.fargosserver = {
    enable = true;
    install = [
      2669644269 # Boss Checklist
      2570931073 # Fargo's Mutant Mod
      2815540735 # Fargo's Souls: Returnal
      2599842771 # AlchemistNPC Lite
      2563309347 # Magic Storage
      2908170107 # SerousCommonLib (Magic Storage dep)
      2831752947 # LuiAFK Reborn
      2565639705 # Ore Excavator (VeinMiner)
      2619954303 # Recipe Browser
      2707400823 # Auto Reforge
    ];
  };
};
#==================================================================================

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.05"; # Did you read the comment?

}
