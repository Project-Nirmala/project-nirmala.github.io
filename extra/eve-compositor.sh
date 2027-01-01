pkgname=eve-compositor
pkgver=1.0
pkgrel=6
pkgdesc="Eve, a GTK 3 window manager for Papaya"
depends="devel pkgconf gtk3 wysteria-terminal"
source="dist/eve-compositor-1.0.tar.gz"
sha256="af36019c5f2db3d89e2bc7ded6ec466b47841a9c71e0321c15263773729d3bbb"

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
