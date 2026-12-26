pkgname=awk-bin
pkgver=0.9
pkgrel=51
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r51.tar.gz"
sha256="d2e4bcb5b0ffc0b641d4f10bd4372b63fcb205c3db4a7f86ff66b5c9fa6e93b2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
