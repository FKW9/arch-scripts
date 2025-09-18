#!/bin/bash
set -e

echo "Stopping VNC, Cinnamon and Xorg processes..."

pkill -f x11vnc || true

pkill -f cinnamon-session || true
pkill -f cinnamon-screensaver || true
pkill -f cinnamon-settings-daemon || true
pkill -f nemo || true

pkill -f "Xorg :1" || true

if [ -n "$DBUS_SESSION_BUS_PID" ]; then
    kill "$DBUS_SESSION_BUS_PID" || true
fi

