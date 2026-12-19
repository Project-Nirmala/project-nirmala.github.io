pkgname=nirmala-tests
pkgver=0.9
pkgrel=34
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r34.tar.gz"
sha256="296949049e670cba23e73155c16e8a9a68411d6009501138ecf8b7ef88a45883"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
