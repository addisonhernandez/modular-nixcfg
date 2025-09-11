{ inputs, self, ... }:
{
  imports = [ inputs.easy-hosts.flakeModule ];

  easy-hosts = {
    perClass = class: { modules = [ "${self}/modules/${class}" ]; };
    # perTag = tag: { modules = [ "${self}/modules/<something_here>/${tag}" ]; };

    hosts = {
      # defaultHostAttrs = {
      #   arch = "x86_64";
      #   class = "nixos";
      #   modules = [ ];
      #   specialArgs = { };
      # };
      greenbeen = {
        path = ./greenbeen;
        tags = [ "desktop" ];
      };
      hedgehog = {
        path = ./hedgehog;
        tags = [ "laptop" ];
      };
      jeeves = {
        path = ./jeeves;
        tags = [
          "desktop"
          "mediacenter"
          "server"
        ];
      };
      vulcan = {
        path = ./vulcan;
        tags = [
          "headless"
          "server"
        ];
      };
    };

    shared.modules = [
      # agenix
      # catppuccin
      # editors
      # firefox
      # fish
      # flatpak
      # fonts
      # home-manager ?
      # librewolf
      # locale
      # nh
      # nix
      # nixpkgs
      # openssh
      # pay-respects ?
      # pipewire
      # systemd-boot
      # tailscale
      # udisks
      # xserver
    ];
    # shared.specialArgs = {};
  };
}
