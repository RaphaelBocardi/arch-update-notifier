pkgname=arch-update-notifier
pkgver=1.0.0
pkgrel=1
pkgdesc="Notificacoes periodicas de atualizacoes para Pacman, AUR e Flatpak no KDE Plasma"
arch=('any')
url="[https://github.com/RaphaelBocardi/arch-update-notifier](https://github.com/RaphaelBocardi/arch-update-notifier)"
license=('MIT')
depends=('pacman-contrib' 'libnotify' 'kdialog')
optdepends=('yay: verificar atualizacoes do AUR' 'flatpak: verificar atualizacoes do Flatpak')
source=(
  "arch-update-pacman.sh"
  "arch-update-aur.sh"
  "arch-update-flatpak.sh"
  "arch-update-pacman.service"
  "arch-update-pacman.timer"
  "arch-update-aur.service"
  "arch-update-aur.timer"
  "arch-update-flatpak.service"
  "arch-update-flatpak.timer"
)
sha256sums=('SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP')

package() {
  cd "$srcdir"
  for repo in pacman aur flatpak; do
    install -Dm755 "arch-update-${repo}.sh" "$pkgdir/usr/local/bin/arch-update-${repo}.sh"
    install -Dm644 "arch-update-${repo}.service" "$pkgdir/usr/lib/systemd/user/arch-update-${repo}.service"
    install -Dm644 "arch-update-${repo}.timer" "$pkgdir/usr/lib/systemd/user/arch-update-${repo}.timer"
  done
}
