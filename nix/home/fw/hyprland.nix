{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [ ../modules/hyprland.nix ];

  home.packages = with pkgs; [
    brightnessctl
  ];

  wayland.windowManager.hyprland = {
    extraConfig = ''
      require("~/dotfiles/nix/home/fw/hyprland.lua")
    '';
  };

  services.hypridle = {
    enable = true;
    settings =
      let
        light = "${pkgs.brightnessctl}/bin/brightnessctl";
      in
      {
        general = {
          after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
          lock_cmd = "hyprlock";
        };
        listener = [
          {
            timeout = 300;
            on-timeout = "${light} --save; ${light} --min-value";
            on-resume = "${light} --restore";
          }
          {
            timeout = 600;
            on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"disable\" })'";
            on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
          }
          {
            timeout = 1500;
            on-timeout = "systemctl suspend";
            on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
          }
        ];
      };
  };
}
