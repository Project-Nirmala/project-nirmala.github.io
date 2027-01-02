pkgname=eve-data-bin
handle=eve-data
pkgver=1.0
pkgrel=1
pkgdesc="Tango icons, MIME database and GTK defaults for Eve (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-eve-data-1.0-1/eve-data-1.0-1-x86_64.tar.gz"
sha256="6877c4ef2e8d1a146633a15a25fdd3ce9bfb6bbfb824604cc36d0efe63a66e16"

build() {
    :
}

package() {
    cp -R "$srcdir/eve-data-1.0-1/." "$pkgdir/"
}
