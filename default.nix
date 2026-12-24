let
  nixpkgs = (import ./lon.nix).nixpkgs;
  pkgs = import nixpkgs { };
in
(import "${nixpkgs}/nixos/lib/eval-config.nix" {
  modules = [
    "${nixpkgs}/nixos/modules/virtualisation/disk-image.nix"
    { image.format = "raw"; }
    ./configuration.nix
  ];
}).config.system.build.image
