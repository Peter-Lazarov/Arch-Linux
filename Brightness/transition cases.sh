#!/bin/bash

# Dell P2422H
ddcutil detect 2>/dev/null | grep -q "DELL P2422H" && \
ddcutil setvcp 10 25

# Laptop
brightnessctl set 10%

kscreen-doctor -o | grep -q "DP-1" && \
kscreen-doctor output.DP-1.brightness.42

kscreen-doctor -o | grep -q "HDMI-A-2" && \
kscreen-doctor output.HDMI-A-2.brightness.42
