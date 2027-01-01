pkgname=wysteria-terminal-bin
handle=wysteria-terminal
pkgver=1.2
pkgrel=1
pkgdesc="Wysteria, a GTK 3 terminal emulator for Papaya (prebuilt)"
depends="pkgconf gtk3 ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-wysteria-terminal-1.2-1/wysteria-terminal-1.2-1-x86_64.tar.gz"
sha256="6d2bff0bce92cca6cf729ad5495e6f5895351be3327d937aa14e58c14b7347f5"

build() {
    :
}

package() {
    cp -R "$srcdir/wysteria-terminal-1.2-1/." "$pkgdir/"
}
