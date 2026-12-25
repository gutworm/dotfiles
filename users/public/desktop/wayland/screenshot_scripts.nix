{
  username,
  pkgs,
  ...
}:
{
  home-manager.users.${username}.home.packages = with pkgs; [
    grim
    slurp
    wayfreeze
    (writeShellScriptBin "screenshot-region-without-saving" ''
      pipe=$(mktemp -u).fifo
      mkfifo "$pipe"
      wayfreeze --hide-cursor --after-freeze-timeout 100 --after-freeze-cmd "echo > $pipe" &
      wayfreeze_pid=$!
      read -r < "$pipe"
      geometry=$(slurp -d)
      grim -g "$geometry" - | wl-copy
      kill "$wayfreeze_pid" 2>/dev/null
      rm -f "$pipe"
    '')
    (writeShellScriptBin "screenshot-region" ''
      pipe=$(mktemp -u).fifo
      mkfifo "$pipe"
      wayfreeze --hide-cursor --after-freeze-timeout 100 --after-freeze-cmd "echo > $pipe" &
      wayfreeze_pid=$!
      read -r < "$pipe"
      geometry=$(slurp -d)
      file_path="$HOME/Pictures/Screenshots/$(date "+%Y-%m-%d_%H-%M-%S_screenshot.png")"
      grim -g "$geometry" - | tee "$file_path" | wl-copy
      if [[ -s $file_path ]]; then
        notify-send -u low "Screenshot saved"
      else
        notify-send -u critical "Screenshot not saved!"
        rm -f "$file_path" 
      fi
      kill "$wayfreeze_pid" 2>/dev/null
      rm -f "$pipe"
    '')
    (writeShellScriptBin "screenshot-fullscreen" ''
      pipe=$(mktemp -u).fifo
      mkfifo "$pipe"
      wayfreeze --hide-cursor --after-freeze-timeout 100 --after-freeze-cmd "echo > $pipe" &
      wayfreeze_pid=$!
      read -r < "$pipe"
      file_path="$HOME/Pictures/Screenshots/$(date "+%Y-%m-%d_%H-%M-%S_screenshot.png")"
      grim - | tee "$file_path" | wl-copy
      if [[ -s $file_path ]]; then
        notify-send -u low "Screenshot saved"
      else
        notify-send -u critical "Screenshot not saved!"
        rm -f "$file_path" 
      fi
      kill "$wayfreeze_pid" 2>/dev/null
      rm -f "$pipe"
    '')
  ];

}
