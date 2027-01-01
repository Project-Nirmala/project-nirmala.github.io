pkgname=wysteria-terminal
pkgver=1.2
pkgrel=1
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya"
depends="devel pkgconf gtk3 ttf-dejavu"
source="dist/wysteria-terminal-1.2.tar.gz"
sha256="af09484f3edfcf27302921a473e0ad81cc2ad136d53d652e2381dfda2989a6be"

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
