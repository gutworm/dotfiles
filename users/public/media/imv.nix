{ username, ... }:
{
  home-manager.users.${username} =
    {
      pkgs,
      ...
    }:
    {
      xdg.mimeApps.defaultApplications = {
        "image/jpeg" = "imv.desktop";
        "image/png" = "imv.desktop";
        "image/gif" = "imv.desktop";
        "image/*" = "imv.desktop";
      };

      home.packages = [
        pkgs.libheif
        (pkgs.writeShellScriptBin "simv" ''
          	  dir="''${1:-.}"
                    find "$dir" -maxdepth 1 -type f -printf '%T@ %p\0' \
                      | sort -z -rn \
                      | cut -z -d' ' -f2- \
                      | xargs -0 imv
        '')
      ];

      programs.imv = {
        enable = true;
        settings = {
          binds = {
            "<Shift+J>" = "zoom -2";
            "<Shift+K>" = "zoom 2";
            "<Shift+X>" = "exec rm '$imv_current_file'; close";
            "<Ctrl+p>" = "prev";
            "<Ctrl+n>" = "next";
            "<c>" = ''exec wl-copy "$imv_current_file"'';
          };
        };
      };
    };
}
