pkgname=evewm
pkgver=2.4
pkgrel=1
pkgdesc="Eve, a small window manager for Papaya"
depends="devel"
source="dist/eve-2.4.tar.gz"
sha256="e1db1d2889fa202ed86a2d6cc244eac8c9ec17a2f34f878df9faa3d037f2f65d"

build() {
    cd "$srcdir/eve-$pkgver"
    cc -O2 -Wall -o evewm evewm.c -lpapaya
}

package() {
    mkdir -p "$pkgdir/usr/bin"
    cp "$srcdir/eve-$pkgver/evewm" "$pkgdir/usr/bin/evewm"
    chmod 755 "$pkgdir/usr/bin/evewm"
}
