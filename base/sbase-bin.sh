pkgname=sbase-bin
pkgver=0.9
pkgrel=36
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r36.tar.gz"
sha256="c029962a34870b5be05efa26c6aae2814540655926aafb3be5dfe60df36fa03c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
