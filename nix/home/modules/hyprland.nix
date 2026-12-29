{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
{
  imports = [
    ./wayland.nix
    ./ashell.nix # status bar
    # ./hyprshade.nix # color temperature
    # ./hyprshell.nix
  ];

  services.hyprpaper.enable = true;
  stylix.targets.hyprland.hyprpaper.enable = false;

  gtk.enable = true;

  wayland.windowManager.hyprland =
    let
      pkgs-stable = import inputs.nixpkgs-stable { system = pkgs.stdenv.system; };
    in
    {
      enable = true;
      package = pkgs-stable.hyprland;
      systemd.enable = false; # https://wiki.nixos.org/wiki/Hyprland
      configType = "lua";
      extraConfig = ''
        require("~/dotfiles/nix/home/modules/hyprland.lua")
      '';
    };
}
