pkgname=nirmala-base
pkgver=0.1
pkgrel=62
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r62.tar.gz"
sha256="c2283c535d9ba7214c065aedda853ad03754c9f04387214c7a8d9949fb2fbcc5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
