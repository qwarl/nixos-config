{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # plasma-manager = {
    #   url = "github:nix-community/plasma-manager";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   inputs.home-manager.follows = "home-manager";
    # };

    yazi = {
      url = "github:sxyazi/yazi";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland";
    };

    hyprpanel = {
      url = "github:Jas-SinghFSU/HyprPanel";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ngosen = {
      url = "github:qwarl/ngosen";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # auto-cpufreq = {
    #   url = "github:AdnanHodzic/auto-cpufreq";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
    };

    floorp = {
      url = "github:Floorp-Projects/Floorp-Nix";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    # llama-cpp-rocm = {
    #   url = "path:./pkgs/llama-cpp-rocm";
    # };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      # plasma-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";

      info = {
        users = [
          "hyprland"
          "kde"
          "qwarl"
          "quan"
          "server"
        ];
        stateVersion = "26.05";
        configPaths = {
          pc = {
            kde = "/home/kde/nixos";
            hyprland = "/mnt/common/nixos";
          };

          server = {
            server = "/home/server/nixos-config";
          };
        };
        email = "quannngoc98@gmail.com";
      };

      # Import các overlays
      overlays = import ./overlays { inherit inputs; };

      # Module dùng chung để nạp overlays
      common-modules = [
        {
          nixpkgs.overlays = [
            # overlays.additions
            overlays.modifications
          ];
        }
      ];
    in
    {
      nixosConfigurations = {
        vm = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs info; };

          modules = [
            { nixpkgs.hostPlatform = system; }
            ./hosts/vm/configuration.nix
            home-manager.nixosModules.home-manager

            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.sharedModules = [
                # plasma-manager.homeModules.plasma-manager
                inputs.sops-nix.homeManagerModules.sops
              ];
              home-manager.users.quan = import ./modules/users/quan.nix;
              home-manager.extraSpecialArgs = { inherit inputs info; };
            }
          ];
        };
        pc = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs info; };

          modules = common-modules ++ [
            { nixpkgs.hostPlatform = system; }
            ./hosts/pc/configuration.nix

            home-manager.nixosModules.home-manager

            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.sharedModules = [
                inputs.sops-nix.homeManagerModules.sops

                {
                  imports = [
                    ./modules/pc/home
                    ./modules/shared/home-manager
                  ];

                  batMod = true;
                  direnvMod = true;
                  ezaMod = true;
                  fdMod = true;
                  fontsMod = true;
                  fzfMod = true;
                  ghMod = true;
                  gitMod = true;
                  mpvMod = true;
                  neovimMod = true;
                  rcloneMod = true;
                  ripgrepMod = true;
                  tmuxMod = true;
                  vscodeMod = false;
                  weztermMod = true;
                  yaziMod = true;
                  zedMod = true;
                  zoxideMod = true;
                  zshMod = true;
                  sopsMod = true;
                }
              ];
              home-manager.users.hyprland = import ./modules/users/hyprland.nix;
              # home-manager.users."kde" = {
              #   imports = [
              #     ./modules/users/kde.nix
              #     #   inputs.plasma-manager.homeModules.plasma-manager
              #   ];
              # };
              # home-manager.users."hyprland" = import ./modules/users/hyprland.nix;
              home-manager.extraSpecialArgs = { inherit inputs info; };
            }
          ];
        };
        server = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs info; };

          modules = [
            { nixpkgs.hostPlatform = system; }
            ./hosts/server/configuration.nix
            home-manager.nixosModules.home-manager

            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.sharedModules = [
                inputs.sops-nix.homeManagerModules.sops

                {
                  imports = [
                    ./modules/server/home
                    ./modules/shared/home-manager
                  ];

                  batMod = true;
                  ezaMod = true;
                  fdMod = true;
                  fzfMod = true;
                  ghMod = true;
                  gitMod = true;
                  neovimMod = true;
                  rcloneMod = true;
                  ripgrepMod = true;
                  tmuxMod = true;
                  yaziMod = true;
                  zoxideMod = true;
                  zshMod = true;
                  sopsMod = true;
                }
              ];
              home-manager.users.server = import ./modules/users/server.nix;
              home-manager.extraSpecialArgs = { inherit inputs info; };
            }
          ];
        };
      };
    };
}
