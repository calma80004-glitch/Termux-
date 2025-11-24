#!/bin/bash
mkdir -p /var/run/dbus
dbus-daemon --system --fork

vncserver -geometry 1366x768 :1

websockify --web=/usr/share/novnc/ 8080 localhost:5901 &

supervisord -c /etc/supervisor/conf.d/supervisord.conf
