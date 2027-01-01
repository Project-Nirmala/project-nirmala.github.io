pkgname=libpng-bin
handle=libpng
pkgver=1.6.59
pkgrel=1
pkgdesc="PNG image library (prebuilt)"
depends="zlib"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-libpng-1.6.59-1/libpng-1.6.59-1-x86_64.tar.gz"
sha256="f69b2d5d1d641799a1850123cce086bc556ee5c69e4a52696bd4a01ac08c03d2"

build() {
    :
}

package() {
    cp -R "$srcdir/libpng-1.6.59-1/." "$pkgdir/"
}
