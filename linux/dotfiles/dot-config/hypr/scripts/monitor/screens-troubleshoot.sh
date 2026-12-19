#!/usr/bin/env bash

hyprmoncfg apply default --confirm-timeout 0

##hyprctl --batch "keyword monitor HDMI-A-1, disable; keyword monitor DP-1, disable"
#hyprctl eval 'hl.monitor({ output = "HDMI-A-1", disabled = true }); hl.monitor({ output = "DP-1", disabled = true })'
## wait 2 seconds
#sleep 2
#hyprctl reload
