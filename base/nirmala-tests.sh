pkgname=nirmala-tests
pkgver=0.1
pkgrel=62
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r62.tar.gz"
sha256="e9ec0d1407171b5439dc7652bc158fe7e338f81bb85fd03b89ad323173c54752"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
