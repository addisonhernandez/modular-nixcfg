{
  config,
  lib,
  pkgs,
  self,
  ...
}:
let
  inherit (config.system.nixos) release;
  arch = pkgs.stdenv.hostPlatform.parsed.cpu.name;
  hostName = config.networking.hostName or "nixos";
  rev = self.shortRev or self.dirtyShortRev or "dirty";
  imageName = "${hostName}-${release}-${rev}-${arch}";
in
{
  image = {
    baseName = lib.mkImageMediaOverride imageName;
    extension = lib.mkImageMediaOverride "iso";
  };

  isoImage = {
    appendToMenuLabel = "";
    contents = [
      {
        source = lib.cleanSource self;
        target = "/flake";
      }
    ];
    squashfsCompression = "zstd -Xcompression-level 22";
    volumeID = lib.mkImageMediaOverride imageName;
  };

  system.switch.enable = false;
}
