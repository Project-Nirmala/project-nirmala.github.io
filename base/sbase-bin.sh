pkgname=sbase-bin
pkgver=0.9
pkgrel=36
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r36.tar.gz"
sha256="572aa7412bc60c9fccb4c6f7af30ed065d3ac87ca3b5017daff6dccc7bb4333b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
