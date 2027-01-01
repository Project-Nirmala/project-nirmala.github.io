pkgname=wysteria-terminal-bin
handle=wysteria-terminal
pkgver=1.1
pkgrel=3
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya (prebuilt)"
depends="pkgconf gtk3 ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-wysteria-terminal-1.1-3/wysteria-terminal-1.1-3-x86_64.tar.gz"
sha256="a4c99ed4cb8cb01a0b02687c671d4e836936bd7f791596dc205433df02b43f68"

build() {
    :
}

package() {
    cp -R "$srcdir/wysteria-terminal-1.1-3/." "$pkgdir/"
}
