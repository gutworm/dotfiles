{ username, ... }:
{
  home-manager.users.${username} =
    {
      config,
      pkgs,
      ...
    }:
    {
      programs.ncmpcpp = {
        enable = true;
        package = pkgs.ncmpcpp.override { visualizerSupport = true; };
        bindings = [
          {
            key = "ctrl-p";
            command = "scroll_up";
          }
          {
            key = "ctrl-n";
            command = "scroll_down";
          }
          {
            key = "<";
            command = "move_home";
          }
          {
            key = ">";
            command = "move_end";
          }
          {
            key = "0";
            command = "volume_up";
          }
          {
            key = "9";
            command = "volume_down";
          }
        ];
        settings = {
          mpd_host = config.services.mpd.network.listenAddress;
          mpd_port = config.services.mpd.network.port;
          song_columns_list_format = "(6f)[default]{l} (30)[default]{t|f} (25)[default]{a} (40)[default]{b}";
          now_playing_prefix = "$b";
          now_playing_suffix = "$/b";
          playlist_display_mode = "classic";
          autocenter_mode = "yes";
          centered_cursor = "yes";
          # Others;
          song_window_title_format = "{%a - }{%t}{ - %b{ Disc %d}}|{%f}";
          follow_now_playing_lyrics = "yes";
          clock_display_seconds = "yes";
          # Bars;
          song_status_format = "$7%t » %a » %b";
          progressbar_look = "━■";
          titles_visibility = "yes";
        };
      };
    };
}
