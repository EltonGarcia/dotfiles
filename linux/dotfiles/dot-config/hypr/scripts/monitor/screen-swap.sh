#!/usr/bin/env bash

monConf=1

if [[ "$monConf" -eq 0 ]]; then
    read name code < <(_get-display-input)

    _monitor-toggle-dell-input

    echo "##### result: $?"
    if [[ "$name" =~ (DisplayPort[\-0-9]*) ]]; then
      hyprctl keyword monitor DP-1, disable
      echo "##### WIll disable DP"
    else
      hyprctl reload
      echo "##### WIll enable DP"
    fi
else
    active=$(hyprmoncfg status --json | jq '.active_profile.name' -r)
    profile="default"
    if [[ $active == $profile ]]; then
        profile="single"
    fi
    echo "#### applying profile $profile"
    hyprmoncfg apply $profile --confirm-timeout 0
fi
