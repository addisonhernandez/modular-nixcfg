{
  description = "Addison's Modular NixOS and Home-Manager Config";

  inputs = {
    ## Building blocks
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-25.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.follows = "nixpkgs-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    flake-parts.url = "github:hercules-ci/flake-parts";
    hardware.url = "github:nixos/nixos-hardware";
    systems.url = "github:nix-systems/x86_64-linux";

    ## Flake inputs
    agenix.url = "github:ryantm/agenix";
    agenix.inputs = {
      nixpkgs.follows = "nixpkgs";
      home-manager.follows = "home-manager";
      systems.follows = "systems";
      darwin.follows = "";
    };

    catppuccin.url = "github:catppuccin/nix";
    catppuccin.inputs.nixpkgs.follows = "nixpkgs";

    easy-hosts.url = "github:tgirlcloud/easy-hosts";

    secrets.url = "git+ssh://git@codeberg.org/addison/secrets.git?ref=main&shallow=1";
    secrets.inputs.agenix.follows = "agenix";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    ## Non-flake inputs
    # <name>.url = "...";
    # <name>.flake = false;
  };

  outputs =
    { flake-parts, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } { imports = [ ./modules/flake ]; };
}
