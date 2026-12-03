#!/usr/bin/env bash
export DISPLAY=:0
export DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u)/bus"

if ! command -v flatpak >/dev/null 2>&1; then
  kdialog --title "Flatpak" --icon "system-software-update" \
    --passivepopup "Nenhuma atualização disponível" 10
  exit 0
fi

raw=$(flatpak remote-ls --updates --columns=application,version 2>/dev/null)
if [ -z "$raw" ]; then
  kdialog --title "Flatpak" --icon "system-software-update" \
    --passivepopup "Nenhuma atualização disponível" 10
  exit 0
fi

count=$(printf '%s\n' "$raw" | sed '/^$/d' | wc -l)
if [ "$count" -gt 8 ]; then
  kdialog --title "Flatpak" --icon "system-software-update" \
    --passivepopup "$count atualizações disponíveis" 12
  exit 0
fi

msg=""
while IFS=$'\t' read -r app new_ver; do
  [ -z "$app" ] && continue
  cur_ver=$(flatpak info --show-version "$app" 2>/dev/null)
  if [ -n "$cur_ver" ]; then
    msg="${msg}• <b>${app}</b>: ${cur_ver} → <b>${new_ver:-nova}</b>\n"
  else
    msg="${msg}• <b>${app}</b>: → <b>${new_ver:-nova}</b>\n"
  fi
done <<< "$raw"

kdialog --title "Flatpak" --icon "system-software-update" \
  --passivepopup "${msg%\\n}" 15
