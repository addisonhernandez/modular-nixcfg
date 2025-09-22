{ inputs, ... }:
{
  # Fix "too many open files"
  security.pam.loginLimits = [
    {
      domain = "*";
      item = "nofile";
      type = "-";
      value = "65535";
    }
  ];

  environment.etc."nix/flake-channels/nixpkgs".source = inputs.nixpkgs;
}
