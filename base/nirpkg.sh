pkgname=nirpkg
pkgver=0.9
pkgrel=36
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r36.tar.gz"
sha256="4096d0c4debd78317af808f41f8053346ca0b8ae1a3ae5b1b934979e7842eac6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
