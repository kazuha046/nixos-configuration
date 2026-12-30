{
  description = "NixOS configuration with Home Manager by Kazuha046";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    nixcord.url = "github:kaylorben/nixcord";
    handy.url = "github:cjpais/Handy";
    craftapps.url = "github:olafkfreund/nix-craftapps";
    noctalia.url = "github:noctalia-dev/noctalia";
    koala-clash.url = "github:kazuha046/koala-clash-nix";
    happ.url = "github:kazuha046/happ-nix";
    anime-games-launcher.url = "github:an-anime-team/anime-games-launcher";
    nvf.url = "github:notashelf/nvf";
    porthole.url = "github:kazuha046/porthole-nix";
    tg-ws-proxy.url = "github:pialtor/tg-ws-proxy-flake";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    niri = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mac-style-plymouth = {
      url = "github:SergioRibera/s4rchiso-plymouth-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    creamlinux-installer = {
      type = "github";
      owner = "Novattz";
      repo = "creamlinux-installer";
      flake = false;
    };

    cordial = {
      url = "git+https://github.com/luohoa97/cordial?submodules=1";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    zapret-rust = {
      url = "github:Sergeydigl3/zapret-discord-youtube-rust";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    kazuha-bot = {
      url = "github:kazuha046/Kazuha7777Bot";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dynamic-drpc-wayland = {
      url = "github:kazuha046/discord-dynamic-status-wayland";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      craftapps,
      ...
    }@inputs:
    let
      system = "x86_64-linux";

      # Vendored steamfiles reports 0.1.4, nixpkgs hardcodes 1.17.4
      rimsortOverlay = final: prev: {
        rimsort = final.callPackage ./overlays/rimsort.nix { };
      };

      # cargo 1.100 changed build script OUT_DIR layout (nixpkgs PR #607267).
      # Only needed on pkgs-unstable; nixos-26.11 still ships cargo 1.99.1.
      missionCenterCargo110Fix = final: prev: {
        mission-center = prev.mission-center.overrideAttrs (old: {
          postPatch =
            prev.lib.replaceStrings
              [ "$SRC_DIR/build/subprojects/magpie/src/debug/build/native/nvtop-src" ]
              [ "$SRC_DIR/build/subprojects/magpie/src/debug/build/magpie-platform-linux/native/nvtop-src" ]
              old.postPatch;
        });
      };

      pkgs-unstable = import nixpkgs-unstable {
        inherit system;

        overlays = [
          rimsortOverlay
          missionCenterCargo110Fix
        ];

        config = {
          allowUnfree = true;

          permittedInsecurePackages = [
            "rider-2026.2.4"
          ];
        };
      };
    in
    {
      nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit inputs pkgs-unstable;
        };

        modules = [
          ({ ... }: {
            nixpkgs.config.allowUnfree = true;

            nix.settings = {
              extra-substituters = [
                "https://cache.nixos-cuda.org"
              ];

              extra-trusted-public-keys = [
                "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
              ];
            };

            nixpkgs.overlays = [
              inputs.mac-style-plymouth.overlays.default
              inputs.niri.overlays.niri
              inputs.koala-clash.overlays.default

              rimsortOverlay

              (final: prev: {
                unstable = pkgs-unstable;
              })
            ];
          })

          ./hosts/desktop

          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;

              users.mrkir = import ./home/home.nix;

              extraSpecialArgs = {
                inherit inputs pkgs-unstable craftapps;
              };
            };
          }
        ];
      };
    };
}
