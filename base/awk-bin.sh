pkgname=awk-bin
pkgver=0.9
pkgrel=36
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r36.tar.gz"
sha256="0ab618cea2bcef2c3fa5bd81e3c52472325eb766f6a9f5a9cfd6509728707539"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
