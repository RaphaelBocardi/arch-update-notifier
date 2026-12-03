#!/usr/bin/env bash
export DISPLAY=:0
export DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u)/bus"

if ! command -v yay >/dev/null 2>&1; then
  kdialog --title "AUR" --icon "system-software-update" \
    --passivepopup "Nenhuma atualização disponível" 10
  exit 0
fi

raw=$(yay -Qua 2>/dev/null)
if [ -z "$raw" ]; then
  kdialog --title "AUR" --icon "system-software-update" \
    --passivepopup "Nenhuma atualização disponível" 10
  exit 0
fi

count=$(printf '%s\n' "$raw" | sed '/^$/d' | wc -l)
if [ "$count" -gt 8 ]; then
  kdialog --title "AUR" --icon "system-software-update" \
    --passivepopup "$count atualizações disponíveis" 12
  exit 0
fi

msg=""
while IFS= read -r line; do
  [ -z "$line" ] && continue
  pkg=$(printf '%s' "$line" | awk '{print $1}')
  old_ver=$(printf '%s' "$line" | awk '{print $2}')
  new_ver=$(printf '%s' "$line" | awk '{print $4}')
  msg="${msg}• <b>${pkg}</b>: ${old_ver} → <b>${new_ver}</b>\n"
done <<< "$raw"

kdialog --title "AUR" --icon "system-software-update" \
  --passivepopup "${msg%\\n}" 15
