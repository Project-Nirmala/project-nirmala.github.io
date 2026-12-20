pkgname=awk-bin
pkgver=0.9
pkgrel=36
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r36.tar.gz"
sha256="b56a351c8fd0ca2da9cee89318ef5a0547a61717484a2e576c07e1ae9cd4b21a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
