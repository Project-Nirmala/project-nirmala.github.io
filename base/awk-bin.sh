pkgname=awk-bin
pkgver=0.9
pkgrel=35
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r35.tar.gz"
sha256="f80e5c3eddee877fd612c345255e6d338b51b516be60e7783aee26b4c30d5be6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
