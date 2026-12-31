pkgname=nirmala-tests
pkgver=0.1
pkgrel=67
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r67.tar.gz"
sha256="19494a8c86a5005b130f5043534f801d861f0acf7c509dffc39e98d6f9a1305e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
