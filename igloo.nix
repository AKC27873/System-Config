# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running 'nixos-help').

{ config, pkgs, ... }:
let
  pkgsUnstable = import <nixpkgs-unstable> {
    config = {
      allowUnfree = true;
      permittedInsecurePackages = [
        "openssl-1.1.1w"
      ];
    };
  };
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
   nixpkgs.config.permittedInsecurePackages = [
  "openssl-1.1.1w"
    ];
   hardware.enableRedistributableFirmware = true;

   hardware.bluetooth = {
	   enable = true;
	   powerOnBoot = true;
	   settings = {
		   General = {
			   Experimental = true;
		   };
	   };
   };
  environment.shells = with pkgs; [fish];
  users.defaultUserShell = pkgs.fish;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "igloo"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  # Set your time zone.
  time.timeZone = "America/New_York";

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
  # services.xserver.enable = true;
  # # Enable the XFCE Desktop Environment.
  #  services.xserver.displayManager.lightdm.enable = true;
  #  services.xserver.desktopManager.xfce.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  # Enable KDE applications
  programs.kdeconnect.enable = true;
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  programs.nix-ld.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;
  fonts.packages = with pkgs; [
	  nerd-fonts.fira-code
		  nerd-fonts.droid-sans-mono
		  nerd-fonts.noto
		  nerd-fonts.hack
		  nerd-fonts.ubuntu
  ];


  # Define a user account. Don't forget to set a password with 'passwd'.
  users.users.akc27 = {
    isNormalUser = true;
    description = "akc27";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "kvm" "docker" ];
    packages = with pkgs; [
     thunderbird
     fish
    ];
  };

  nix.settings.trusted-users = [ "root" "@wheel" ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };


  #  Install firefox.
  programs.firefox.enable = true;
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  # List packages installed in system profile. To search, run:
  # nix search wget

  environment.systemPackages = with pkgs; [
   pkgsUnstable.ghostty
   pkgsUnstable.gh
   pkgs.devenv
   pkgs.kdePackages.bluedevil
   pkgsUnstable.tree-sitter
   pkgs.wget
   pkgsUnstable.tmux
   pkgsUnstable.busybox
   pkgsUnstable.toybox
   pkgsUnstable.inetutils
   pkgs.openvpn
   pkgsUnstable.gcc
   pkgsUnstable.jq
   pkgs.gnumake
   pkgs.ripgrep
   pkgs.fd
   pkgs.nodejs_24
   pkgs.devenv
   pkgsUnstable.binutils
   pkgs.glibc.dev
   pkgs.eza
   pkgs.flameshot
   pkgs.xclip
   pkgs.brightnessctl
   pkgs.libreoffice
   pkgs.unzip
   pkgs.p7zip
   pkgs.bat
   pkgs.bat-extras.core
   pkgs.git
   pkgs.python314
   pkgs.python313Packages.uv
   pkgs.curl
   pkgs.docker
   pkgs.docker-compose
   pkgs.discord
   pkgs.spotify
   pkgs.virtio-win
   pkgs.qemu
   pkgs.OVMF
   pkgsUnstable.rustup
   pkgsUnstable.go
   pkgsUnstable.tinygo
   pkgsUnstable.lld
   pkgs.starship

   # Themes and fonts
   pkgs.nerd-fonts.jetbrains-mono
   pkgs.nerd-fonts.fira-code
   pkgs.nerd-fonts.jetbrains-mono
   pkgs.nerd-fonts.fira-code
   pkgs.Nordic
   pkgs.whitesur-kde
   pkgs.whitesur-cursors
   pkgs.whitesur-gtk-theme
   pkgs.whitesur-icon-theme
  ];


  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:
  services.flatpak.enable = true;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [pkgs.xdg-desktop-portal-gtk];
  services.tailscale.enable = true;
  virtualisation.docker.enable = true;
  programs.fish.enable = true;

virtualisation.libvirtd = {
  enable = true;
  qemu = {
    package = pkgs.qemu_kvm;
    runAsRoot = true;
    swtpm.enable = true;
    };
  };
  # enabling Virt manager 
  programs.virt-manager.enable = true;
  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

}
