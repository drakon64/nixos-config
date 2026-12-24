{
  config,
  lib,
  pkgs,
  ...
}:

let
  lon = import ./lon.nix;
in
{
  imports = [
    #./hardware-configuration.nix
    (import lon.hjem { }).nixosModules.default
  ];

  boot = {
    loader.systemd-boot.enable = true;
    supportedFilesystems.zfs = lib.mkForce false;
  };

  console.keyMap = "gb";

  environment.systemPackages = with pkgs; [
    intellij-idea-oss
    lon
    nixfmt
    nix-init
    rider
    xivlauncher
  ];

  hardware.nvidia.open = true;

  i18n.defaultLocale = "en_GB.UTF-8";

  networking.hostName = "Evie";

  nix = {
    channel.enable = false;
    package = pkgs.lixPackageSets.stable.lix;
    settings.auto-optimise-store = true;
  };

  nixpkgs = {
    config.allowUnfree = true;

    overlays = [
      (final: prev: {
        inherit (prev.lixPackageSets.stable)
          nix-direnv
          nix-init
          nixpkgs-review
          ;
      })
    ];
  };

  programs = {
    direnv.enable = true;
    firefox.enable = true;
    fish.enable = true;

    nh = {
      enable = true;

      clean = {
        enable = true;
        extraArgs = "--no-direnv";
      };
    };

    steam = {
      enable = true;
      localNetworkGameTransfers.openFirewall = true;
      remotePlay.openFirewall = true;
    };

    vim.enable = true;
  };

  services = {
    desktopManager.cosmic.enable = true;
    displayManager.cosmic-greeter.enable = true;
    openssh.enable = true;
    xserver.videoDrivers = [ "nvidia" ];
  };

  system.stateVersion = "26.11";

  time.timeZone = "Europe/London";

  users.users.evie = {
    extraGroups = [ "wheel" ];
    initialPassword = "evie";
    isNormalUser = true;
    shell = pkgs.fish;
  };
}
