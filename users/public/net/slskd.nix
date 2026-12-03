{
  lib,
  config,
  username,
  ...
}:
{
  home-manager.users.${username} = {
    home.persistence."/persist" = {
      directories = [
        ".local/share/slskd"
      ];
    };
  };

  services.slskd = {
    enable = true;
    environmentFile = config.sops.templates."slskd_env".path;
    user = username;
    settings = {
      shares.directories = [
        "[Albums]/persist/home/${username}/Music/Albums"
      ];
    };
  };

  systemd.services.slskd.wantedBy = lib.mkForce [ ];
}
