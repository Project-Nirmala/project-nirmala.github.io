pkgname=nirmala-base
pkgver=0.9
pkgrel=36
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r36.tar.gz"
sha256="1ba770487c23fe583bade1d49ecf36e57416570395d255bba53983de53e8671d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
