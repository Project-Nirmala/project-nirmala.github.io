pkgname=libintl-bin
handle=libintl
pkgver=1
pkgrel=1
pkgdesc="Pass-through gettext library (static) (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-libintl-1-1/libintl-1-1-x86_64.tar.gz"
sha256="5e86fff69c88381cc1d7ae26c490240f4317e7485ab63b4215322ae10a29559d"

build() {
    :
}

package() {
    cp -R "$srcdir/libintl-1-1/." "$pkgdir/"
}
