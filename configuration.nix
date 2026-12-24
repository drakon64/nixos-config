# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  ...
}:

{
  #imports = [
  #  ./hardware-configuration.nix
  #];

  boot.loader = {
    efi.canTouchEfiVariables = true;
    systemd-boot.enable = true;
  };

  console.keyMap = "gb";

  environment.systemPackages = with pkgs; [ ];

  hardware.nvidia.open = true;

  i18n.defaultLocale = "en_GB.UTF-8";

  networking.hostName = "Evie";

  nix = {
    package = pkgs.lixPackageSets.stable.lix;
    settings.auto-optimise-store = true;
  };

  nixpkgs.config.allowUnfree = true;

  programs = {
    firefox.enable = true;
    fish.enable = true;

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
