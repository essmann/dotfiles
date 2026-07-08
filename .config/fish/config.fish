source /usr/share/cachyos-fish-config/cachyos-config.fish


# personal shortcuts
set -x coding $HOME/Documents/coding
set -x fishconf $HOME/.config/fish/config.fish
set -x lab $HOME/lab/homelab
set -x remindmeconf $HOME/.local/bin/remindme
set -x waybarconf $HOME/.config/waybar/config.jsonc
set -x waybardir $HOME/.config/waybar
#SSH

set -x SSH_AUTH_SOCK $XDG_RUNTIME_DIR/ssh-agent.socket

fish_add_path /home/essmann/.dotnet/tools

echo "[ENV VARIABLES]"
echo "coding  ->  $coding "
echo "lab -> $lab"
echo "fishconf -> $fishconf"
echo "remindmeconf -> $remindmeconf"
# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end


zoxide init fish | source
