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
    eden # switch 1 emulator
    nicotine-plus # music downloading
    osu-lazer # ...
    strawberry # music player
    spotify # music
    wine # windows wrapper
  ];
}
