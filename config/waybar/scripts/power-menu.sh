#!/usr/bin/env bash
# ponytail: plain rofi -dmenu instead of wlogout (not installed) — swap if a nicer UI is wanted later.

choice=$(printf 'Bloquear\nSair\nReiniciar\nDesligar' | rofi -dmenu -p 'power' -theme-str 'window {width: 200px;}')

case "$choice" in
  Bloquear) hyprlock ;;
  Sair) hyprctl dispatch exit ;;
  Reiniciar) systemctl reboot ;;
  Desligar) systemctl poweroff ;;
esac
