{ config, lib, pkgs, ... }:

{
  home.packages = with pkgs; [
    docker-compose
    lazydocker
    gh
    git
    delta # Git syntax highlighting pager
    lean4
    cargo
    eclipses.eclipse-java
    go
    nodejs_24
    logisim-evolution
    kicad
    proton-vpn
    python312Packages.pip # Python Pip
    (python3.withPackages (ps: with ps; [
      pillow
      tkinter
      requests
    ]))
    pkg-config # C utility for libraries
    clang
    clang-tools
    cmake
    cmake-language-server
    cmake-lint
    cmake-format
    antigravity-ide
  ];

  programs.lazygit = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    enableFishIntegration = true;
    package = pkgs.lazygit;
    settings = {
      gui.showFileTree = true;
      git.pagers = [
        {
          pager = "delta --dark --paging=never";
        }
      ];
    };
  };

}
