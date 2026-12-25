pkgname=nirmala-tests
pkgver=0.9
pkgrel=49
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r49.tar.gz"
sha256="852cd4c1510a1f9a12818b01a6620e6db139c107d663267196b8a125155b10ce"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
