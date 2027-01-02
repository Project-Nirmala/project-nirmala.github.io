pkgname=eve-settings
pkgver=2.4
pkgrel=1
pkgdesc="Eve appearance settings"
depends="pkgconf gtk3"
source="dist/eve-2.4.tar.gz"
sha256="e1db1d2889fa202ed86a2d6cc244eac8c9ec17a2f34f878df9faa3d037f2f65d"

build() {
    cd "$srcdir/eve-$pkgver"
    cc -O2 -Wall -o eve-settings eve-settings.c $(pkg-config --static --cflags --libs gtk+-3.0)
}

package() {
    cd "$srcdir/eve-$pkgver"
    mkdir -p "$pkgdir/usr/bin" "$pkgdir/usr/share/applications"
    cp eve-settings "$pkgdir/usr/bin/"
    chmod 755 "$pkgdir/usr/bin/eve-settings"
    cp eve-settings.desktop "$pkgdir/usr/share/applications/"
}
