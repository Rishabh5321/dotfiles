{ inputs, pkgs, username, ... }:
{
  imports = [
    inputs.dux-greeter.nixosModules.default
  ];

  programs.dms-greeter = {
    enable = true;
    compositor.name = "hyprland"; # Or "niri" or "sway"
    package = inputs.dux-greeter.packages.${pkgs.stdenv.hostPlatform.system}.default;
    configHome = "/home/${username}";
  };
}
