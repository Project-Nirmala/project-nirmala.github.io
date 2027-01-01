pkgname=wysteria-terminal-bin
handle=wysteria-terminal
pkgver=1.0
pkgrel=2
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya (prebuilt)"
depends="pkgconf gtk3 ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-wysteria-terminal-1.0-2/wysteria-terminal-1.0-2-x86_64.tar.gz"
sha256="b67a00d6e26cb196292ac06d3a3a5b2f396390d3d5e22d92e7bdf38b78c3fd77"

build() {
    :
}

package() {
    cp -R "$srcdir/wysteria-terminal-1.0-2/." "$pkgdir/"
}
