# Top level flake-parts module
#
# - Bootstraps nixos, darwin, home-manager, and utility modules
# - Set config-wide settings (`systems`, `pkgs`, formatter, etc.)
{
  inputs,
  # self,
  ...
}:
{
  # Enable flake-parts config introspection
  # See: https://flake.parts/options/flake-parts.html#opt-debug
  debug = true;

  imports = [
    # "${self}/modules/home-manager"
    # "${self}/modules/nixos"
    # "${self}/modules/utils"

    # ./overlays
    # ./packages

    # ./checks.nix
    ./formatter.nix
    # ./lib.nix
    ./shell.nix
  ];

  systems = import inputs.systems;

  perSystem =
    { system, ... }:
    {
      # Override the `pkgs` arg passed automatically to modules to allow
      # installation of packages with unfree licenses
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
        config.allowUnfreePredicate = _: true;
      };
    };

  # [todo] sections for:
  # - [X] args
  # - [ ] checks
  # - [X] formatter
  # - [ ] lib
  # - [ ] overlays
  # - [ ] packages
}
