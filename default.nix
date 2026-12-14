let
  sources = import ./npins;
in
import sources.nix-darwin {
  nixpkgs = sources.nixpkgs;
  configuration = ./configuration.nix;
}
