pkgname=nirmala-tests
pkgver=0.1
pkgrel=72
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r72.tar.gz"
sha256="eaa8e74cb519ed151267c4726356a0bef8c34c0269b749f98b2b9b864d8db3c6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
