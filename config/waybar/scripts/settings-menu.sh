#!/usr/bin/env bash
# ponytail: rofi list of shortcuts instead of a real control-center widget.

choice=$(printf 'Áudio\nRede\nBluetooth\nMonitores' | rofi -dmenu -p 'settings')

case "$choice" in
  Áudio) pavucontrol ;;
  Rede) kitty -e nmtui ;;
  Bluetooth) kitty -e bluetoothctl ;;
  Monitores) ~/.config/hypr/scripts/monitor-layout menu ;;
esac
