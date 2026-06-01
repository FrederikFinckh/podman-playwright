#!/bin/bash
set -e

export DISPLAY=:99

Xvfb :99 -screen 0 1920x1080x24 &
fluxbox &
x11vnc -display :99 -forever -nopw -rfbport 5900 &
websockify --web=/usr/share/novnc 6080 localhost:5900 &

exec npx -y playwright@1.60.0 run-server --port 3000 --host 0.0.0.0
