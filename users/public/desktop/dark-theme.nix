{ username, ... }:
{
  programs.dconf.enable = true;
  home-manager.users.${username} =
    { pkgs, ... }:
    {
      home.sessionVariables = {
        GTK_THEME = "Adwaita:dark";
      };

      dconf = {
        settings = {
          "org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
          };
        };
      };
      gtk = {
        enable = true;
        theme = {
          name = "Adwaita-dark";
          package = pkgs.gnome-themes-extra;
        };
        gtk3 = {
          theme.name = "Adwaita-dark";
          extraConfig = {
            gtk-application-prefer-dark-theme = 1;
          };
        };
        gtk4 = {
          theme.name = "Adwaita-dark";
          extraConfig = {
            gtk-application-prefer-dark-theme = 1;
          };
        };
      };
      qt = {
        enable = true;
        platformTheme.name = "gtk3";
        style.name = "adwaita-dark";
      };
    };
}
