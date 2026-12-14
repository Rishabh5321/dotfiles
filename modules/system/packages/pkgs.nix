{ pkgs
, inputs
, ...
}:
{

  # ===== SYSTEM PACKAGES =====
  environment.systemPackages =
    # let
    #   stremio = pkgs.callPackage ../../../pkgs/stremio-linux-shell.nix { };
    #   # fladder = pkgs.callPackage ../../../pkgs/fladder.nix { };
    # in
    with pkgs; [

      # --- Desktop & UI Customization ---
      nwg-look
      afterglow-cursors-recolored
      papirus-icon-theme
      adwaita-icon-theme
      hicolor-icon-theme
      dracula-icon-theme # Dracula icons
      qogir-icon-theme # Qogir icons
      # tela-icon-theme # Tela icons

      # --- GTK Themes ---
      # nordic

      # ===== DEVELOPMENT TOOLS =====
      # act # GitHub Actions local runner
      android-tools # ADB and fastboot
      antigravity-cli # Antigravity Agent
      # cachix # Binary cache management
      docker # Container runtime
      docker-compose # Multi-container orchestration
      git # Version control
      gh # GitHub CLI
      github-desktop # GitHub GUI client
      # gitnuro # Git GUI client
      nil # Nix LSP server
      nixd # Nix language server
      # nixpkgs-fmt # Nix code formatter
      # nixpkgs-review # Nixpkgs PR review tool
      # nix-prefetch # Nix package prefetcher
      # nix-prefetch-github # Fetch GitHub repos for Nix
      # nix-update # Nix package update tool
      nh # Nix helper
      # opencode # CLI Coding
      # opencode-desktop
      openssl # Cryptography toolkit
      geminicommit # Gemini commit message generator
      # zed-editor # Editor
      # nix-fast-build # Building flakes
      # gemini-cli-bin # AI
      lazygit # Git TUI client
      lazydocker # Docker container management
      # winboat # Windows

      # ===== EDITORS & IDEs =====
      # android-studio # Android IDE
      # antigravity # AI-powered text editor by Google
      # code-cursor # AI-powered VS Code fork
      micro # Simple terminal editor
      # kiro # AI-powered text editor
      obsidian # Knowledge management
      vim # Classic text editor
      vscode # VS Code editor
      zed-editor # zed

      # ===== TERMINAL APPLICATIONS =====
      alacritty # GPU-accelerated terminal
      atuin # Shell history with sync
      bat # Enhanced cat with syntax highlighting
      bluetui
      bottom
      btop # Resource monitor
      eza # Modern ls replacement
      fastfetch # System information tool
      fzf # Fuzzy finder
      # ghostty # Terminal emulator
      # gnome-console # GNOME terminal
      htop # Process monitor
      jq # JSON processor
      lm_sensors # Sensors
      # ranger # File manager
      s-tui
      tealdeer # Simplified man pages
      tree # Directory tree viewer
      # typer # Interactive typing test
      # toipe # Terminal typing test
      zsh # Advanced shell

      # ===== WEB BROWSERS =====
      # brave # Privacy-focused browser
      firefox # Mozilla Firefox
      google-chrome # Google Chrome
      # librewolf # Privacy-hardened Firefox

      # ===== COMMUNICATION & SOCIAL =====
      ayugram-desktop
      beeper # Universal chat client
      discord # Gaming communication
      # ferdium # Multi-service messaging
      # telegram-desktop # Telegram client
      # thunderbird-latest # Email client

      # ===== MEDIA & ENTERTAINMENT =====
      jellyfin-media-player # Media center client
      # mangayomi # Manga reader
      # miru # Video streaming client
      delfin # jellyfin media player
      # mpv-unwrapped # Video player
      # kodi # Media center client
      # spotify # Music streaming
      # stremio-linux-shell # Media streaming
      vlc # Multimedia player
      pear-desktop # YouTube Music client
      eog # For Image Viewing
      qimgv # image viewer
      # xnviewmp # image viewer
      # yazi # File manager

      # ===== GAMING =====
      aisleriot # Card Game
      protontricks # Proton compatibility tool
      pysolfc # Solitaire Game
      gamescope # Gaming compositor
      heroic # Epic Games launcher
      # hydralauncher
      # lutris # Gaming platform manager
      mangohud # Gaming overlay
      steam # Steam gaming platform
      steam-rom-manager
      umu-launcher # Umu

      # ===== FILE MANAGEMENT =====
      file-roller # Archive manager
      filezilla # FTP client
      # kdePackages.dolphin # KDE file manager
      nautilus # GNOME file manager
      qbittorrent # BitTorrent client
      unrar # RAR extraction
      unzip # ZIP extraction

      # ===== SYSTEM UTILITIES =====
      cliphist # Clipboard manager
      # cloudflare-warp # VPN client
      # fast-cli # Internet speed test
      duf # Disk usage in terminal
      gnome-disk-utility # Disk management
      gparted # Partition manager
      gnome-keyring # Credential management
      gnome-system-monitor # System monitoring
      gsettings-desktop-schemas # GSettings schemas for GLib/GIO
      grim # Screenshot tool
      mesa # Graphics drivers
      mission-center # System information
      networkmanagerapplet # Network management
      nload # Network monitoring
      nwg-look # GTK theme manager
      pciutils
      podman-desktop # Container management GUI
      # podman-tui # Container management TUI
      # resources # System monitor
      # rquickshare # File sharing
      samba # SMB/CIFS support
      slurp # Screen area selection
      speedtest-cli # Network speed test
      swappy # Screenshot annotation
      awww # Wallpaper manager
      # tailscale # VPN mesh network
      virt-viewer # Virtual machine viewer
      vulkan-tools # Vulkan utilities
      wgcf # Cloudflare WARP config
      wget # File downloader
      winetricks # Windows compatibility
      wl-clipboard # Wayland clipboard
      dig # DNS lookup
      killall
      powertop # Power management

      # ===== OFFICE & PRODUCTIVITY =====
      # libreoffice # Office suite
      onlyoffice-desktopeditors # Alternative office suite
      gopeed # Download Manager
      # varia # Download Manager

      # ===== THEMES & ICONS =====
      dracula-icon-theme # Dracula icons
      papirus-icon-theme # Papirus icons
      qogir-icon-theme # Qogir icons
      tela-icon-theme # Tela icons

      # ===== QT THEMING =====
      kdePackages.qtstyleplugin-kvantum # Qt5/6 Kvantum plugin
      kdePackages.qtwayland # Qt6 Wayland support
      qt6.qtwayland # Qt6 Wayland support
      qt6Packages.qtstyleplugin-kvantum # Qt5 Kvantum plugin
      qt5.qtbase # Qt5 base
      qt5.qtsvg # Qt5 SVG support
      qt5.qtwayland # Qt5 Wayland support

      # ===== APPLICATIONS =====
      # deja-dup              # Backup tool
      # grayjay # Video platform client
      packet # File sharing
      # pods                  # Podcast client
      # popcorntime           # Movie streaming
      # protonup-qt           # Proton version manager
      # resilio-sync          # File synchronization
      # vivaldi               # Vivaldi browser
      # vivaldi-ffmpeg-codecs # Vivaldi media codecs

      #VPN
      proton-vpn

      # --- Custom / Flake Inputs ---
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.antigravity
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.ab-download-manager
      # inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.anymex
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.bitchord
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.better-control
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.brave-origin
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.cage-xtmapper
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.fladder
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.helium
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.hydralauncher
      # inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.mangayomi
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.vysetv
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.opencode
      # inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.playtorrio-v2
      # inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.shonenx
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.stremio-enhanced
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.sorayomi
      inputs.custom-packages.packages.${pkgs.stdenv.hostPlatform.system}.teledrive

      inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta
      # inputs.surge.packages.${pkgs.stdenv.hostPlatform.system}.default
      # inputs.skwd-wall.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

  # ===== FONTS CONFIGURATION =====
  fonts = {
    packages = with pkgs; [
      # ===== SYSTEM FONTS =====
      noto-fonts # Google Noto fonts
      noto-fonts-color-emoji # Emoji support
      noto-fonts-cjk-sans # CJK language support
      font-awesome # Icon font
      # symbola # Unicode symbols
      powerline # Powerline symbols

      # ===== PROGRAMMING FONTS =====
      fira-code # Ligature programming font
      fira-code-symbols # Fira Code symbols

      # ===== ICON FONTS =====
      material-icons # Material Design icons
      material-symbols # Material Symbols icons

      # ===== NERD FONTS =====
      nerd-fonts.ubuntu-sans # Ubuntu Sans with icons
      nerd-fonts.ubuntu-mono # Ubuntu Mono with icons
      nerd-fonts.ubuntu # Ubuntu with icons
      nerd-fonts.roboto-mono # Roboto Mono with icons
      nerd-fonts.profont # ProFont with icons
      nerd-fonts.noto # Noto with icons
      nerd-fonts.monaspace # Monaspace with icons
      nerd-fonts.meslo-lg # Meslo LG with icons
      nerd-fonts.jetbrains-mono # JetBrains Mono with icons
      nerd-fonts.caskaydia-cove
      nerd-fonts.meslo-lg
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only

      roboto
      (google-fonts.override { fonts = [ "Inter" ]; })

      # Monospace
      jetbrains-mono
    ];
  };
}
