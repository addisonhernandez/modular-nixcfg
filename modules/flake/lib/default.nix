{ lib, ... }:
let
  myLib = {
    util = import ./util.nix { inherit lib; };
  };
in
{
  flake.lib = myLib;
}
