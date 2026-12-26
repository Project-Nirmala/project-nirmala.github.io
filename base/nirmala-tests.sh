pkgname=nirmala-tests
pkgver=0.9
pkgrel=51
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r51.tar.gz"
sha256="5e9694906ac3a8528606e9b260433ddd15bdef235a7d1166d97ebcb3ed4f660c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
