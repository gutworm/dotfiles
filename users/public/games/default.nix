{
  username,
  ...
}:
{
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;
  users.users.${username}.extraGroups = [ "gamemode" ];

  home-manager.users.${username} =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    let
      home = config.home.homeDirectory;
      jail = inputs.jail-nix.lib.extend {
        inherit pkgs;
        additionalCombinators =
          builtinCombinators: with builtinCombinators; {
            permissions = compose [
              gui
              gpu
              pipewire
              pulse
              wayland
              xwayland
              network
              (dbus {
                talk = [
                  "org.freedesktop.Notifications"
                  "com.canonical.AppMenu.Registrar"
                  "com.canonical.Unity.LauncherEntry"
                  "org.freedesktop.ScreenSaver"
                  "com.canonical.indicator.application"
                  "org.kde.StatusNotifierWatcher"
                  "org.freedesktop.portal.Documents"
                  "org.freedesktop.portal.Flatpak"
                  "org.freedesktop.portal.Desktop"
                  "org.freedesktop.portal.Notifications"
                  "org.freedesktop.portal.FileChooser"
                ];
                call = [
                  "org.freedesktop.portal.*=*@/org/freedesktop/portal/desktop"
                ];
                broadcast = [
                  "org.freedesktop.portal.Desktop=*@/org/freedesktop/portal/desktop"
                ];
              })
              (ro-bind "/sys/class/drm" "/sys/class/drm")
              (try-rw-bind "${home}/.local/share/Games" "${home}/.local/share/Games")
              (try-rw-bind "${home}/.local/share/lutris" "${home}/.local/share/lutris")
              (try-rw-bind "${home}/.local/share/umu" "${home}/.local/share/umu")
              (try-rw-bind "${home}/.cache/lutris" "${home}/.cache/lutris")
              (try-rw-bind "${home}/.config/unity3d" "${home}/.config/unity3d")
              (try-rw-bind "${home}/.local/state/Heroic" "${home}/.local/state/Heroic")
              (add-pkg-deps [
                pkgs.gamemode
                pkgs.gamescope
                pkgs.winetricks
                pkgs.wineWow64Packages.stable
                pkgs.procps
                pkgs.steam-run
              ])
            ];
          };
      };
    in
    {
      home.persistence."/persist" = {
        directories = [
          ".config/unity3d"
          ".local/share/lutris"
          ".local/share/umu"
          ".local/share/Games"
          ".cache/lutris"
        ];
      };

      home.packages = [
        # (jail "lutris-jail" pkgs.lutris [jail.combinators.permissions])
        (jail "bash-jail" pkgs.bash [ jail.combinators.permissions ])
      ];
    };
}
