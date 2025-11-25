#!/bin/bash
# https://www.azerothcore.org/wiki/linux-restarter

# Trigger 
# Add this to GUI launchers if needed
# gnome-terminal -- bash -c "~/server_files/build/core_files/bin/2025_11_25_azeroth_bin_script/auto_start_server/gnome_start_server.sh; exec bash"
# or for KDE
# crontab -e
# @reboot gnome-terminal -- bash -c "~/server_files/build/core_files/bin/2025_11_25_azeroth_bin_script/auto_start_server/gnome_start_server.sh; exec bash"

cd ~/server_files/build/core_files/bin/2025_11_25_azeroth_bin_script/auto_start_server
chmod +x start_loop_tmux_world.sh
chmod +x start_loop_tmux_auth.sh
gnome-terminal -- bash -c "./start_loop_tmux_world.sh; exec bash" &
gnome-terminal -- bash -c "./start_loop_tmux_auth.sh; exec bash" &

