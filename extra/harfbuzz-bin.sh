pkgname=harfbuzz-bin
handle=harfbuzz
pkgver=10.2.0
pkgrel=1
pkgdesc="Prebuilt single-threaded HarfBuzz library for Nirmala"
depends="freetype"
source="dist/harfbuzz-10.2.0-1-x86_64.tar.gz"
sha256="7309293460ccc31f7d3d92233bf78dea5ee0849a19b31d9c3c44f4b22802da63"

build() {
    :
}

package() {
    cp -R "$srcdir/harfbuzz-10.2.0-1/." "$pkgdir/"
}
