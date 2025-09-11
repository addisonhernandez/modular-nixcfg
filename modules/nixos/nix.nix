{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  flakeInputs = lib.filterAttrs (
    name: input: name != "self" && lib.isType "flake" input
  ) inputs;
in
{
  nix = {
    package = pkgs.lixPackageSets.latest.lix;

    registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
    nixPath = lib.mapAttrsToList (n: v: "${n}=${v.outPath}") flakeInputs;

    channel.enable = false;

    settings = {
      auto-optimise-store = true;
      extra-substituters = [ "https://nix-community.cachix.org" ];
      extra-trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
      flake-registry = "";
      http-connections = 50; # default: 25
      keep-going = true;
      # allowed-users = [ "@wheel" ]; # default: [ "*" ]
      trusted-users = [ "@wheel" ];
      use-xdg-base-directories = true;
      warn-dirty = false;

      experimental-features = [
        "auto-allocate-uids"
        "cgroups"
        "flakes"
        "lix-custom-sub-commands"
        "nix-command"
        "no-url-literals"
        "pipe-operator"
      ];
      auto-allocate-uids = true;
      use-cgroups = true;
    };
  };

}
