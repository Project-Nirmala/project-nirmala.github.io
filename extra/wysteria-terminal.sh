pkgname=wysteria-terminal
pkgver=1.1
pkgrel=2
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya"
depends="devel pkgconf gtk3 ttf-dejavu"
source="dist/wysteria-terminal-1.1.tar.gz"
sha256="56779bff581d2a23ed4943f7bd0f5502f43072f850265cb5a8e9e9743f22fa73"

build() {
    cd "$srcdir/wysteria-terminal-$pkgver"
    cc -O2 -Wall -Wextra $(pkg-config --cflags gtk+-3.0) -o wysteria-terminal wysteria-terminal.c \
        $(pkg-config --static --libs gtk+-3.0)
}

package() {
    mkdir -p "$pkgdir/usr/bin"
    cp "$srcdir/wysteria-terminal-$pkgver/wysteria-terminal" "$pkgdir/usr/bin/wysteria-terminal"
    chmod 755 "$pkgdir/usr/bin/wysteria-terminal"
}
