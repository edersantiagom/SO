#!/bin/bash
export DISPLAY=:99

# Limpiar bloqueos viejos si el contenedor se reinició
rm -f /tmp/.X99-lock /tmp/.X11-unix/X99

# Iniciar pantalla virtual sin restricciones de acceso
Xvfb :99 -screen 0 1280x720x24 -ac &

# Esperar hasta que :99 esté realmente listo
for i in $(seq 1 10); do
  if [ -S /tmp/.X11-unix/X99 ]; then
    break
  fi
  sleep 1
done

fluxbox &
x11vnc -display :99 -forever -shared -nopw -rfbport 5900 &
websockify --web=/usr/share/novnc/ 6080 localhost:5900 &
exec java -jar /app/app.jar
