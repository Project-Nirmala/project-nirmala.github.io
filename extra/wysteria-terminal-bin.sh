pkgname=wysteria-terminal-bin
handle=wysteria-terminal
pkgver=1.1
pkgrel=2
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya (prebuilt)"
depends="pkgconf gtk3 ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-wysteria-terminal-1.1-2/wysteria-terminal-1.1-2-x86_64.tar.gz"
sha256="4f347a9c882090de7a810e78d59505e4eceb923445f86513fe54dad62e8a400a"

build() {
    :
}

package() {
    cp -R "$srcdir/wysteria-terminal-1.1-2/." "$pkgdir/"
}
