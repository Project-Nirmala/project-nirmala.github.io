pkgname=evewm
pkgver=1.0
pkgrel=1
pkgdesc="EVEwm, a GTK 3 window manager for Papaya"
depends="devel pkgconf gtk3"
source="dist/evewm-1.0.tar.gz"
sha256="0e0c2d1f9e11ba3175565ead577e99d5603efd0bfcb4e4313793606504f63850"

build() {
    cd "$srcdir/evewm-$pkgver"
    cc -O2 -Wall -Wextra $(pkg-config --cflags gtk+-3.0) -o evewm evewm.c \
        $(pkg-config --static --libs gtk+-3.0) -lpapaya
}

package() {
    mkdir -p "$pkgdir/usr/bin"
    cp "$srcdir/evewm-$pkgver/evewm" "$pkgdir/usr/bin/evewm"
    chmod 755 "$pkgdir/usr/bin/evewm"
}
