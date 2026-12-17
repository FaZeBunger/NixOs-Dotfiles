{ pkgs, ... }:
{
  home.packages = [
    pkgs.steam-run # Steam stuff
    pkgs.gamescope # Gaming optimization
    pkgs.mangohud  # FPS overlay, frame timing
    pkgs.piper # Controlls Mouse DPI, Polling Rate, etc.
    pkgs.osu-lazer-bin
    pkgs.linux-wallpaperengine
    pkgs.prismlauncher
    pkgs.lutris
    pkgs.wineWow64Packages.stable
    pkgs.umu-launcher
    pkgs.bottles
  ];
}
