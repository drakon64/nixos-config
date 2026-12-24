let
  nixpkgs = (import ./lon.nix).nixpkgs;
in
import "${nixpkgs}/nixos" {
  configuration = ./configuration.nix;
}
