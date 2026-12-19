pkgname=nirmala-tests
pkgver=0.9
pkgrel=35
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r35.tar.gz"
sha256="a7a6587cd2d312d21781b05cbacc80345e0d49bca60ad0db8b7bf1c712b23513"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
