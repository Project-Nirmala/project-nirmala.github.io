pkgname=awk-bin
pkgver=0.1
pkgrel=73
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r73.tar.gz"
sha256="98f43643e26219131e1dfaff0ad9e2d1bef9b4ec702a0e130a3529edb5203669"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
