#!/bin/bash
INFO="Grupo 5a (Camilo y Yurbreiner) - YD05-V86Y\nUsuario: $(whoami)\nEquipo: $(hostname)\nFecha (date)\nMemoria libre: $(free -h | awk '/^Mem:/ {print $4}')"
zenity --info --title=Monitor Grupo 5a - Sprint 2" --text="$INFO" --width=360
