#!/usr/bin/env bash
# ponytail: pactl + rofi, no sink-switcher dependency needed

mapfile -t names < <(pactl list short sinks | cut -f2)
mapfile -t descs < <(for n in "${names[@]}"; do
  pactl list sinks | awk -v n="$n" '$0 ~ "Name: "n {f=1} f && /Description:/ {sub(/.*Description: /,""); print; exit}'
done)

choice=$(printf '%s\n' "${descs[@]}" | rofi -dmenu -p ' saída de áudio')
[ -z "$choice" ] && exit

for i in "${!descs[@]}"; do
  if [ "${descs[$i]}" = "$choice" ]; then
    sink="${names[$i]}"
    pactl set-default-sink "$sink"
    pactl list short sink-inputs | cut -f1 | xargs -r -I{} pactl move-sink-input {} "$sink"
  fi
done
