{ username, ... }:
{
  home-manager.users.${username} = {
    home.persistence."/persist" = {
      directories = [
        ".local/state/syncthing"
      ];
    };

    services.syncthing = {
      enable = true;
      settings = {
        gui.theme = "dark";
        devices = {
          phone = {
            name = "Pixel";
            id = "DMUXV7C-WXO6AEK-MNURXZZ-JLR7H7U-RYOBFBN-NRGJHTZ-CV4BZ2P-4FNGEAS";
          };
        };
        folders = {
          documents = {
            path = "/persist/home/${username}/Documents";
            devices = [ "phone" ];
          };
          music = {
            path = "/persist/home/${username}/Music";
            devices = [ "phone" ];
          };
          library = {
            path = "/persist/home/${username}/Library";
            devices = [ "phone" ];
          };
        };
        options = {
          localAnnounceEnabled = true;
          progressUpdateIntervalS = false;
          globalAnnounceEnabled = false;
          relaysEnabled = false;
          natEnabled = false;
        };
      };
    };
  };
}
