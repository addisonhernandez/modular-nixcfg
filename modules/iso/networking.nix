{ inputs, lib, ... }:
{
  systemd.services.sshd.wantedBy = lib.mkForce [ "multi-user.target" ];
  users.users.root.openssh.authorizedKeys = {
    keyFiles = inputs.secrets.pubKeys.userKeys;
  };
}
