pkgname=nirmala-tests
pkgver=0.9
pkgrel=36
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r36.tar.gz"
sha256="8f75165ea29e463726cc77a5c5bf0cc24cf38a47f3e73e5b3525a7e42fc322e9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
