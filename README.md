# Arch Update Notifier (Pacman, AUR e Flatpak)

Scripts e timers de usuario (systemd --user) para notificar atualizacoes disponiveis no Arch Linux com KDE Plasma (kdialog --passivepopup), sem instalacao automatica.

## Dependencias
- Obrigatorias: pacman-contrib (checkupdates), libnotify, kdialog
- Opcionais: yay (AUR), flatpak (Flatpak)

## Como instalar o pacote gerado
sudo pacman -U arch-update-notifier-1.0.0-1-any.pkg.tar.zst

## Como ativar os timers no usuario
systemctl --user daemon-reload
systemctl --user enable --now arch-update-pacman.timer arch-update-aur.timer arch-update-flatpak.timer
systemctl --user list-timers 'arch-update-*'

## Ajustes rapidos
- Intervalo e atraso no boot: edite OnBootSec e OnUnitActiveSec nos arquivos .timer e rode systemctl --user daemon-reload && systemctl --user restart arch-update-*.timer
- Limite de itens listados antes do resumo: ajuste [ "$count" -gt 8 ] nos scripts arch-update-*.sh
