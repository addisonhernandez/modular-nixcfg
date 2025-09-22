# Addison's Modular NixOS and Home-Manager Configuration

A collection of configurations for systems I manage with NixOS and Home-Manager, split into modules and organized in a layout that makes sense to me.

The config is mostly self-documenting, for those familiar with Nix. For everyone else (and for my future self), this document serves to explain my configuration choices and motivations.

## Layout

```plaintext
./
├── flake.nix         # Input specification and config entrypoint
│
├── configurations/   # System and userspace configurations
│   ├── home-manager/ # Userspace configs
│   └── nixos/        # NixOS host configs
│
└── modules/          # Reusable option declarations
    ├── flake/        # Toplevel flake components
    │   ├── lib/      # Convenience functions and snippets
    │   ├── overlays/ # Modifications atop nixpkgs
    │   └── packages/ # Software not found in nixpkgs
    ├── home-manager/ # Userspace options
    └── nixos/        # NixOS options
```

## Features

- [Formatter][rel-formatter-module]: [treefmt-nix][gh-treefmt-nix] with options tailored to config files in this repo. Format files on-demand with `nix fmt`.
- [Dev Shell][rel-shell-module]: Enter with `nix develop`. Starts a bash shell with batteries included to lower configuration friction. Additional custom shells can be added with a `devShells.<name>` attribute in the [flake shell module][rel-shell-module], and entered with `nix develop <name>`.
- [Library][rel-lib-module]: Functions and snippets reusable across the configuration. Access the custom library via the toplevel argument `self.lib`, and access the nixpkgs library via toplevel `lib`.
- [easy-hosts][gh-easy-hosts]: build system configurations automatically from modules in a given directory
- [Custom ISO Installer][rel-iso-module]: Contains a copy of my flake and some utilities to bootstrap the installation process for new hosts.

<!-- Links -->

[gh-easy-hosts]: https://github.com/tgirlcloud/easy-hosts
[gh-treefmt-nix]: https://github.com/numtide/treefmt-nix
[rel-formatter-module]: ./modules/flake/formatter.nix
[rel-iso-module]: ./modules/iso
[rel-lib-module]: ./modules/flake/lib
[rel-shell-module]: ./modules/flake/shell.nix
