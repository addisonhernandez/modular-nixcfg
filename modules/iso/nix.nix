{ lib, self, ... }:
{
  # Most settings are pulled from the NixOS config
  imports = [ "${self}/modules/nixos/nix.nix" ];

  nix.settings = {
    auto-optimise-store = lib.mkForce false;

    substituters = [
      "https://catppuccin.cachix.org"
      "https://nix-community.cachix.org"
    ];
    trusted-public-keys = [
      "catppuccin.cachix.org-1:noG/4HkbhJb+lUAdKrph6LaozJvAeEEZj4N732IysmU="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
}
