pkgname=evewm-bin
handle=evewm
pkgver=2.4
pkgrel=1
pkgdesc="Eve, a small window manager for Papaya (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-evewm-2.4-1/evewm-2.4-1-x86_64.tar.gz"
sha256="167616f9550df9bea67a344699c0f1fa41d4747398bff2e6b0ab2695164eaa2e"

build() {
    :
}

package() {
    cp -R "$srcdir/evewm-2.4-1/." "$pkgdir/"
}
