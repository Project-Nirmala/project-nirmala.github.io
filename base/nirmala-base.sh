pkgname=nirmala-base
pkgver=0.9
pkgrel=51
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r51.tar.gz"
sha256="b22ad221935af4c77b132f8bc1df35732315364185cec40c0dbe0a0deb8d7dbb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
