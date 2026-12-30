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
    nicotine-plus # music downloading
    strawberry # music player
    spotify # music
  ];
}
