pkgname=wysteria-terminal-bin
handle=wysteria-terminal
pkgver=1.1
pkgrel=1
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya (prebuilt)"
depends="pkgconf gtk3 ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-wysteria-terminal-1.1-1/wysteria-terminal-1.1-1-x86_64.tar.gz"
sha256="0224c048c894419bddc446a994d92bea8e8181ed77fa100c566882da6603bf18"

build() {
    :
}

package() {
    cp -R "$srcdir/wysteria-terminal-1.1-1/." "$pkgdir/"
}
