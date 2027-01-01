pkgname=eve-compositor-bin
handle=eve-compositor
pkgver=1.0
pkgrel=6
pkgdesc="Eve, a GTK 3 window manager for Papaya (prebuilt)"
depends="pkgconf gtk3 wysteria-terminal"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-eve-compositor-1.0-6/eve-compositor-1.0-6-x86_64.tar.gz"
sha256="6e3a51e38b45627d57e64ee0cea1361fb1120fc3c807a6dbff89ed0ebd4dbeb4"

build() {
    :
}

package() {
    cp -R "$srcdir/eve-compositor-1.0-6/." "$pkgdir/"
}
