pkgname=awk-bin
pkgver=0.9
pkgrel=43
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r43.tar.gz"
sha256="57b923bb99d3de2e2a7f11a6fd0b7de67a75a2fa4090e7d815cf74c31708b539"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
