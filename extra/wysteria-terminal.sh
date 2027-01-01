pkgname=wysteria-terminal
pkgver=1.0
pkgrel=2
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya"
depends="devel pkgconf gtk3 ttf-dejavu"
source="dist/wysteria-terminal-1.0.tar.gz"
sha256="9d28a4c2ceeed978852ef6ee688659acbc5da3ea0f838cfbb7488256574e8e5e"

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
