{
  description = "Laptop and server config";

  inputs = {
    # ==========================
    # Core Nixpkgs & Infrastructure
    # ==========================
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    determinate = {
      url = "github:DeterminateSystems/determinate";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    system-manager = {
      url = "github:numtide/system-manager";
    };
    upgrade-on-shutdown.url = "github:yeshey/nixos-upgrade-on-shutdown";
    distro-grub-themes.url = "github:AdisonCavani/distro-grub-themes";

    # ==========================
    # System Modules & Frameworks
    # ==========================
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    nixgl.url = "github:nix-community/nixGL";

    # ==========================
    # Desktop & Window Managers
    # ==========================
    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ==========================
    # Shells & UI Components
    # ==========================
    caelestia-cli.url = "github:caelestia-dots/cli";
    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.caelestia-cli.follows = "caelestia-cli";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/legacy-v4";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dankMaterialShell = {
      url = "github:AvengeMedia/DankMaterialShell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dux-greeter = {
      url = "github:duxlabs-dev/dux-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # quickshell = {
    #   url = "github:quickshell-mirror/quickshell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    serpantinum = {
      url = "github:ilyamiro/serpantinum";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ==========================
    # Theming & Personalization
    # ==========================
    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wallpapers-repo = {
      url = "github:Rishabh5321/walls";
      flake = false;
    };
    blip.url = "github:blip-net/nix";
    surge.url = "github:SurgeDM/Surge";
    # darkmatter-grub-theme = {
    #   url = "gitlab:VandalByte/darkmatter-grub-theme";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    nixos-plymouth-theme.url = "github:ed7ed/nixos-plymouth-theme/main";
    nixos-plymouth-theme.inputs.nixpkgs.follows = "nixpkgs";
    qylock = {
      url = "github:Darkkal44/qylock";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ==========================
    # Applications & Gaming
    # ==========================
    nixcord.url = "github:FlameFlag/nixcord";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    ghostty = {
      url = "github:ghostty-org/ghostty";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-gaming.url = "github:fufexan/nix-gaming";
    lsfg-vk-flake = {
      url = "github:pabloaul/lsfg-vk-flake/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # surge.url = "github:SurgeDM/Surge";

    # ==========================
    # Personal Projects
    # ==========================
    custom-packages.url = "github:Rishabh5321/custom-packages-flake";
  };

  outputs =
    { self
    , nixpkgs
    , nixpkgs-stable
    , home-manager
    , upgrade-on-shutdown
    , # , sddm-sugar-candy-nix
      nur
    , wallpapers-repo
    , lsfg-vk-flake
    , #, nix-colorizer
      #, plasma-manager
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      username = "rishabh";
      wallpaper = "wall51.jpg";
      flakeDir = "/home/${username}/dotfiles ";
      wallpapers = "${wallpapers-repo}/src";

      pkgs-stable = import nixpkgs-stable {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          allowUnfreePredicate = _: true;
          problems.handlers = {
            "gtk+".broken = "warn"; # or "ignore"
          };
        };
        overlays = [
          # (_: prev: {
          #   openldap = prev.openldap.overrideAttrs {
          #     doCheck = !prev.stdenv.hostPlatform.isi686;
          #   };
          # })
          nur.overlays.default
          # inputs.hyprpanel.overlay
          # sddm-sugar-candy-nix.overlays.default
        ];
      };

      commonArgs = {
        inherit
          inputs
          system
          username
          wallpaper
          flakeDir
          pkgs-stable
          nur
          # nix-colorizer
          # sddm-sugar-candy-nix
          wallpapers
          ;
        inherit (inputs) spicetify-nix;
      };

      mkHost =
        { hostname }:
        let
          nixosSpecialArgs = commonArgs // {
            inherit home-manager;
            inherit self;
            outputs = self;
          };
          homeManagerSpecialArgs = commonArgs // {
            inherit self pkgs;
          };
        in
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = nixosSpecialArgs;
          modules = [
            # Host specific NixOS configuration
            ./hosts/${hostname}/configuration.nix

            # Common NixOS modules
            # inputs.darkmatter-grub-theme.nixosModule
            inputs.stylix.nixosModules.stylix
            inputs.qylock.nixosModules.default
            inputs.nix-flatpak.nixosModules.nix-flatpak
            home-manager.nixosModules.home-manager
            upgrade-on-shutdown.nixosModules.default
            # sddm-sugar-candy-nix.nixosModules.default
            # nur.modules.nixos.default
            lsfg-vk-flake.nixosModules.default
            inputs.mango.nixosModules.mango
            inputs.determinate.nixosModules.default
            inputs.distro-grub-themes.nixosModules.${system}.default
            # Home Manager configuration integrated into NixOS
            {
              home-manager = {
                extraSpecialArgs = homeManagerSpecialArgs;
                useUserPackages = true;
                backupFileExtension = "bak";
                # sharedModules = [ plasma-manager.homeManagerModules.plasma-manager ];
                users.${username} = import ./hosts/${hostname}/home.nix;
              };
            }
          ];
        };
    in
    {
      formatter.${system} = pkgs.nixpkgs-fmt;

      overlays = import ./overlays { inherit inputs self system; };

      # systemConfigs = {
      #   default = system-manager.lib.makeSystemConfig {
      #     modules = [
      #       ./system-manager/configuration.nix
      #       {
      #         nixpkgs.hostPlatform = system;
      #       }
      #     ];
      #     specialArgs = commonArgs // {
      #       inherit inputs;
      #       outputs = self;
      #     };
      #   };
      # };

      nixosConfigurations =
        (builtins.listToAttrs (
          map
            (folder: {
              name = folder;
              value = mkHost { hostname = folder; };
            })
            (
              builtins.filter (name: builtins.pathExists (./hosts + "/${name}/configuration.nix")) (
                builtins.attrNames (builtins.readDir ./hosts)
              )
            )
        ))
        // {
          iso = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = {
              inherit inputs;
              username = "nixos";
              inherit (nixpkgs) lib;
            };
            modules = [
              ./hosts/iso/configuration.nix
              inputs.stylix.nixosModules.stylix
            ];
          };
        };

      packages.${system} = import ./pkgs pkgs;

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.git
          pkgs.home-manager
          pkgs.gnumake
          pkgs.nil # Nix LSP server
          pkgs.nixd # Nix language server
          pkgs.nixpkgs-fmt # Nix code formatter
          pkgs.nixpkgs-review # Nixpkgs PR review tool
          pkgs.nix-prefetch # Nix package prefetcher
          pkgs.nix-prefetch-github # Fetch GitHub repos for Nix
          pkgs.nix-update # Nix package update tool
        ];
        name = "dotfiles";
        shellHook = ''
          echo "Welcome to the dotfiles dev shell!"
        '';
      };

      homeConfigurations = {
        "${username}" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = commonArgs // {
            # inherit nixgl;
          };
          modules = [
            {
              programs.home-manager.enable = true;
            }
            inputs.stylix.homeModules.stylix
            ./system-manager/home/${username}.nix
          ];
        };
      };
    };
}
