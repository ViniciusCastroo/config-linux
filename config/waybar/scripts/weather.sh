#!/usr/bin/env bash
# ponytail: wttr.in already gives an emoji+temp in one field, no icon-mapping needed.
text=$(curl -s --max-time 5 'wttr.in/?format=%c+%t' 2>/dev/null | tr -d '\n')
[ -z "$text" ] && exit 0
tooltip=$(curl -s --max-time 5 'wttr.in/?format=%l:+%C,+%t+(sensação+%f)' 2>/dev/null | tr -d '\n')
printf '{"text":"%s","tooltip":"%s"}\n' "$text" "$tooltip"
