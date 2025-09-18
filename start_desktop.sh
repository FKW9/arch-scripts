#!/bin/bash
set -e
export DISPLAY=:1

Xorg $DISPLAY \
  -config /etc/X11/xorg.conf.d/10-dummy.conf \
  -noreset -logfile /tmp/xorg.log &

sleep 2

# REPLACE WITH YOUR USER 
sudo -u vncuser bash -c '
eval $(dbus-launch --sh-syntax)
export DBUS_SESSION_BUS_ADDRESS
export DBUS_SESSION_BUS_PID
cinnamon-session &
sleep 5
x11vnc -display '"$DISPLAY"' -forever
'

wait
