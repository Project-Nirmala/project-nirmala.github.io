pkgname=eve-panel
pkgver=2.4
pkgrel=1
pkgdesc="Eve panels, application menu and session script"
depends="devel evewm eve-settings"
source="dist/eve-2.4.tar.gz"
sha256="e1db1d2889fa202ed86a2d6cc244eac8c9ec17a2f34f878df9faa3d037f2f65d"

build() {
    cd "$srcdir/eve-$pkgver"
    cc -O2 -Wall -o eve-panel eve-panel.c -lpapaya
}

package() {
    cd "$srcdir/eve-$pkgver"
    mkdir -p "$pkgdir/usr/bin" "$pkgdir/usr/share/applications" "$pkgdir/usr/share/licenses/eve"
    cp eve-panel "$pkgdir/usr/bin/eve-panel"
    cp eve.sh "$pkgdir/usr/bin/eve"
    mkdir -p "$pkgdir/usr/share/themes/Eve/gtk-3.0"
    cp gtk.css "$pkgdir/usr/share/themes/Eve/gtk-3.0/"
    chmod 755 "$pkgdir/usr/bin/eve-panel" "$pkgdir/usr/bin/eve"
    cp wysteria-terminal.desktop "$pkgdir/usr/share/applications/"
    cp LICENSE.* "$pkgdir/usr/share/licenses/eve/"
}
