# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Raw copy of your text configurations inside every single generation
  system.copySystemConfiguration = true;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "nixos"; # Define your hostname.

  # Fix for PPM init failed / UCSI USB-C controller timeout
  boot.kernelParams = [ "initcall_blacklist=ucsi_acpi_init" ];

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Africa/Casablanca";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  # services.xserver.enable = true;

  # Configure keymap in X11
  # services.xserver.xkb = {
  #   layout = "us";
  #   variant = "";
  # };


  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;


  # Enable Blueman
  services.blueman.enable = true;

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
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    # media-session.enable = true;
  };

  # Enable Ananicy
  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp; # C++ rewrite is much lighter on system resources
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."v0s1y" = {
    isNormalUser = true;
    description = "V0S1Y";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Feral GameMode adjusts CPU governor and process niceness automatically
  programs.gamemode.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    # Gamescope isolates the game window and allows low-overhead resolution downscaling
    gamescopeSession.enable = true;
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Install OBS Studio
  programs.obs-studio.enable = true;

  # Install KDE Connect
  programs.kdeconnect.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [

  # Essentials
  git
  gittyup
  curl
  wget
  vim
  neovim
  tmux
  screen
  unzip
  zip
  kdePackages.kate
  nil           # The Nix Language Server
  nixpkgs-fmt   # Recommended formatter for Nix code
  motrix  # Download Manager

  # Networking and diagnostics
  dnsutils
  netcat
  whois
  htop
  tree
  ripgrep
  fd


  # Shell/tooling
  fzf

  # Development
  gcc
  gnumake
  cmake
  nodejs
  python3
  rustc
  cargo

  # Multimedia and graphics
  ffmpeg
  imagemagick
  inkscape
  krita
  kdePackages.kdenlive

  # Office and productivity
  onlyoffice-desktopeditors
  davinci-resolve
  thunderbird
  obsidian

  # Containers and virtualization (optional)
  docker
  docker-compose
  podman

  # System utilities
  logrotate
  tig
  man
  man-pages
  ntfs3g


  # Launcher Tooling
  mangohud       # Performance overlay (FPS, RAM, and thermal tracking)
  protonup-qt    # Easy GUI to install custom Proton-GE compatibility layers
  lutris         # Great for GOG, Epic, and standalone titles
  heroic         # Lightweight native launcher for Epic and GOG
  bottles        # Excellent sandboxed Wine prefix manager for random Windows apps
  (bottles.override {
    removeWarningPopup = true;
  })

  # Communication
  discord

  # This creates a system-wide wrapper specifically to override DaVinci's env variables (Working directly for now)
  # (pkgs.makeDesktopItem {
  #   name = "davinci-resolve"; # Needs to match the original file name to override it
  #   desktopName = "DaVinci Resolve";
  #   genericName = "Video Editor";
  #   exec = "env QT_QPA_PLATFORM=xcb LIBVA_DRIVER_NAME=iHD davinci-resolve";
  #   icon = "davinci-resolve";
  #   terminal = false;
  #   categories = [ "AudioVideo" "Video" "Recorder" ];
  # })

  ];


  environment.sessionVariables = {};

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
