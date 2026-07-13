{
  pkgs,
  info,
  inputs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    # ../../modules/de-wm/kde/system.nix
    ../../modules/pc/system
    ../../modules/shared/system

    inputs.fcitx5-lotus.nixosModules.fcitx5-lotus
    inputs.auto-cpufreq.nixosModules.default
  ];

  services.fcitx5-lotus = {
    enable = true;
    user = "hyprland";

  programs.auto-cpufreq = {
    enable = true;
    settings = {
      battery = {
        ideapad_laptop_conservation_mode = true;
        governor = "powersave";
        turbo = "never";
      };
      charger = {
        governor = "performance";
        turbo = "auto";
      };
    };
  };

  # Bootloader.
  boot = {
    loader = {
      grub = {
        enable = true;
        efiSupport = true;
        default = 3;
        device = "nodev";
        useOSProber = true;
        extraEntries = ''
          menuentry "UEFI Firmware Settings" --class settings {
            fwsetup
          }
        '';
      };
      efi.canTouchEfiVariables = true;
    };
  };

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Ho_Chi_Minh";

  time.hardwareClockInLocalTime = true;

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "vi_VN";
    LC_IDENTIFICATION = "vi_VN";
    LC_MEASUREMENT = "vi_VN";
    LC_MONETARY = "vi_VN";
    LC_NAME = "vi_VN";
    LC_NUMERIC = "vi_VN";
    LC_PAPER = "vi_VN";
    LC_TELEPHONE = "vi_VN";
    LC_TIME = "vi_VN";
  };

  # Enable bluetooth
  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  # Enable the KDE Plasma Desktop Environment.
  # services.displayManager.sddm.enable = true;
  # services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";

    extraLayouts.vn-custom = {
      symbolsFile = ../../modules/custom-keyboard-layout/vn-optimize-v4_3;
      languages = [ "eng" ];
      description = "Custom keyboard layout v4.3.2";
    };
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users = {
    users = {
      kde = {
        isNormalUser = true;
        description = "de";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };
      hyprland = {
        isNormalUser = true;
        description = "wm";
        extraGroups = [
          "input"
          "networkmanager"
          "wheel"
        ];
      };
    };
  };

  services.udev.extraRules = ''
    KERNEL=="uinput", MODE="777", GROUP="input", OPTIONS+="static_node=uinput"
  '';

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    bluez
    git
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = true;
      KbdInteractiveAuthentication = false;
    };
  };

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 30355 ];
  networking.firewall.allowedUDPPorts = [ 30355 ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = info.stateVersion; # Did you read the comment?

  zramSwap = {
    enable = true;
    memoryPercent = 40;
    algorithm = "lz4";
  };

  # Enable module options (uncomment as needed)
  fcitx5Mod = true;
  hardwareAccelerated = true;
  nixLd = true;
  hyprlandModule = true;
  autoMountDrives = true;
  optimizedDocumentation = true;
  polkitModule = true;
  flakeMod = true;
  userCustom.modules.docker = {
    enable = true;
    users = [ "hyprland" ];
  };
  enableExtraSwap = true;
}
