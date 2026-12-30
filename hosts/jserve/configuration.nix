{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ 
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
    extraGroups = [ "networkmanager" "wheel" "users" ];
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
        { user.email = "joannesong00@gmail.com"; }
        { user.name = "jsdev"; }
      ];
    };
    yt-dlp = {
      enable = true;
      settings = {
     	P = "/poly/media/music_unsorted";
	embed-metadata = true;
	embed-thumbnail = true;
      };
    };
  };

  environment.systemPackages = with pkgs; [
    beets
    spotdl
    ffmpeg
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
    allowedTCPPorts = [ 80 443 50300 ];
  };
  systemd.services.tailscaled.serviceConfig.Environment = [ 
    "TS_DEBUG_
    FIREWALL_MODE=nftables" 
  ];

  services.cloudflared = {
    enable = true;
    tunnels = {
      "9d7176df-d7a0-454e-ab77-1482ba0b4e8e" = {
        credentialsFile = "/etc/cloudflared/9d7176df-d7a0-454e-ab77-1482ba0b4e8e.json";
        ingress = {
          "music.jsong.dev" = "http://127.0.0.1:4533";
	  "www.jsong.dev" = "http://127.0.0.1:80";
	  "jsong.dev" = "http://127.0.0.1:80";
	  "slskd.jsong.dev" = "http://127.0.0.1:5030";
        };
        default = "http_status:404";
      };
    };
  };
  
  services.navidrome = {
    enable = true;
    openFirewall = false;
    settings = {
      Address = "127.0.0.1";
      Port = 4533;
      MusicFolder = "/poly/media";
      PurgeMissing = "always";
    };
  };
  
  services.slskd = {
    enable = true;

    environmentFile = "/etc/slskd.env";
    openFirewall = true;
    settings = {
      directories = {
        downloads = "/poly/media/music_unsorted";
        incomplete = "/var/lib/slskd/incomplete";
      };
      shares = {
        directories = [
          "/poly/media/music"
        ];
      };
      web = {
        port = 5030;
        ip_address = "127.0.0.1";
      };
    };
  };
systemd.services.slskd.serviceConfig.UMask = "0002";
  services.caddy = {
    enable = true;
    virtualHosts."http://jsong.dev, http://www.jsong.dev" = {
      extraConfig = ''
        encode gzip
	root * /var/www/website
	file_server
	'';
    };
  };
  users.users.navidrome.extraGroups = [ "users" ];
  users.users.slskd.extraGroups = [ "users" ];

  systemd.tmpfiles.rules = [
    "d /poly/media/music_unsorted 2775 jsong users -"
    "d /poly/media/music          2775 jsong users -"
  ];

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.05"; # Did you read the comment?

}
