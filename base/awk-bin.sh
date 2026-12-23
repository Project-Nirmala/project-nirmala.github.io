pkgname=awk-bin
pkgver=0.9
pkgrel=43
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r43.tar.gz"
sha256="9a6ef9e73d5bda641a6e8d0ddb4a73f40c2bbf0102d410f8b572277206096bdb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
