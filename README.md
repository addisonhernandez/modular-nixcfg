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

- Formatter: [treefmt-nix](https://github.com/numtide/treefmt-nix) with options tailored to config files in this repo. Format files on-demand with `nix fmt`.
- Dev Shell: Enter with `nix develop`. Starts a bash shell with batteries included to lower configuration friction. Additional custom shells can be added with a `devShells.<name>` attribute in the [flake shell module](./modules/flake/shell.nix), and entered with `nix develop <name>`.
- Library: Functions and snippets reusable across the configuration. Access the custom library via the toplevel argument `self.lib`, and access the nixpkgs library via toplevel `lib`.
