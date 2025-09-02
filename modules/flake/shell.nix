{
  perSystem =
    { config, pkgs, ... }:
    {
      devShells.default = pkgs.mkShellNoCC {
        name = "nix-config";
        meta.description = "Dev shell for this config";

        packages = builtins.attrValues {
          inherit (pkgs)
            # Configuration management utilities
            age
            gitMinimal
            home-manager
            just
            nh

            # LSPs and formatters
            lua-language-server
            marksman # md
            nil
            nixd
            prettier # json md yaml
            stylua
            taplo # toml
            tombi # toml
            yaml-language-server
            ;

          inherit (pkgs.lixPackageSets.latest)
            # Alternate nix implementation with convenience features
            lix
            ;

          inherit (config)
            # treefmt defined in ./formatter.nix
            formatter
            ;
        };

        inputsFrom = [ config.formatter ];

        # Environment variables
        NH_FLAKE = ./.;
        NIXPKGS_ALLOW_UNFREE = 1;
        NIX_CONFIG = "extra-experimental-features = ${
          builtins.concatStringsSep " " [
            "auto-allocate-uids"
            "cgroups"
            "flakes"
            "lix-custom-sub-commands"
            "nix-command"
            "no-url-literals"
            "pipe-operator"
          ]
        }";
      };
    };
}
