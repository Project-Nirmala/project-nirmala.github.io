pkgname=eve-compositor-bin
handle=eve-compositor
pkgver=1.0
pkgrel=5
pkgdesc="Eve, a GTK 3 window manager for Papaya (prebuilt)"
depends="pkgconf gtk3 wysteria-terminal"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-eve-compositor-1.0-5/eve-compositor-1.0-5-x86_64.tar.gz"
sha256="2272d925d6fd0eb56c973d2066b55b0314d5b93725ff62f1a4e911b503a52a11"

build() {
    :
}

package() {
    cp -R "$srcdir/eve-compositor-1.0-5/." "$pkgdir/"
}
