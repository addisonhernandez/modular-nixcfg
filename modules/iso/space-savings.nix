{ lib, pkgs, ... }:
{
  documentation = {
    enable = lib.mkForce false;

    dev.enable = lib.mkForce false;
    doc.enable = lib.mkForce false;
    info.enable = lib.mkForce false;
    man.enable = lib.mkForce false;
    man.man-db.enable = lib.mkForce false;
    nixos.enable = lib.mkForce false;
  };

  programs.git.package = pkgs.gitMinimal;

  system.installer.channel.enable = false;
}
