pkgname=eve-compositor
pkgver=1.0
pkgrel=1
pkgdesc="Eve, a GTK 3 window manager for Papaya"
depends="devel pkgconf gtk3"
source="dist/eve-compositor-1.0.tar.gz"
sha256="2db1a2726a1796750e42a0137cf749d42a579497ff2ecc481a4f291566085934"

build() {
    cd "$srcdir/eve-compositor-$pkgver"
    cc -O2 -Wall -Wextra $(pkg-config --cflags gtk+-3.0) -o eve-compositor eve-compositor.c \
        $(pkg-config --static --libs gtk+-3.0) -lpapaya
}

package() {
    mkdir -p "$pkgdir/usr/bin"
    cp "$srcdir/eve-compositor-$pkgver/eve-compositor" "$pkgdir/usr/bin/eve-compositor"
    chmod 755 "$pkgdir/usr/bin/eve-compositor"
}
