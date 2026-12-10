{
  config,
  lib,
  pkgs,
  ...
}:
{

  imports = [
    ./networking
    ./virtualisation.nix
  ];

  # settings
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # disable nix channels
  nix.channel.enable = false;

  # systemd bootloader
  boot.loader.systemd-boot.enable = true;

  # networking
  networking.hostName = "chicken";
  # Pick only one of the below networking options.
  networking.networkmanager.enable = true; # Easiest to use and most distros use this by default.

  # time zone
  time.timeZone = "Europe/Vienna";

  # internationalisation properties
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    keyMap = "de-latin1";
    # useXkbConfig = true; # use xkb.options in tty.
  };

  # Enable CUPS to print documents.
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };

  # Switch to SUPERIOR dbus
  services.dbus.implementation = "broker";

  # Enable upower
  services.upower.enable = true;

  # OpenCL compute support for the Intel GPU (including hashcat).
  hardware.graphics.extraPackages = [ pkgs.intel-compute-runtime ];

  # Enable sound.
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };
  # Better performance
  security.rtkit.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Enable keyring storage
  services.gnome.gnome-keyring.enable = true;

  # age secrets
  # agenix runs BEFORE impermanence
  age.identityPaths = [ "/persistent/data/home/hannah/nixcfg/keys/id_ed25519" ];

  # user accounts
  users.mutableUsers = false;
  users.users.hannah = {
    isNormalUser = true;
    hashedPasswordFile = config.age.secrets.passwd.path;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "video"
      "wireshark"
      "networkmanager"
      "docker" # goofy docker for ecsc ;(
    ]; # Enable ‘sudo’ for the user.
    packages = [ ];
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    wireshark
    nautilus # for xdg gnome

  ];

  # Display Manager
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${lib.getExe pkgs.tuigreet} --time --remember --remember-session";
        user = "greeter";
      };
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal"; # Without this errors will spam on screen
    # Without these bootlogs will spam on screen
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };

  # System-wide installation to make it recogizable by the display manager
  programs.niri = {
    enable = true;
    package = pkgs.niri;
  };
  niri-flake.cache.enable = false;

  xdg.portal = {
    config.common.default = "gnome";

    extraPortals = lib.mkForce [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-gnome
    ];
  };

  # Install wireshark + adds wireshark group
  programs.wireshark = {
    enable = true;
    # capture usb traffic
    usbmon.enable = true;
  };

  # Enable catlock
  programs.catlock.enable = true;

  programs.nix-ld.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true; # Show battery charge of Bluetooth devices
        ControllerMode = "bredr";
      };
    };
  };

  # Shell
  programs.bash.enable = false;
  programs.zsh.enable = true;

  # Fingerprint
  services.fprintd.enable = true;
  services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix;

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

  # Enable USB multiplexing daemon. (for IOS device interaction)
  services.usbmuxd.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.05"; # Did you read the comment?
}
