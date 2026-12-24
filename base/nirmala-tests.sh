pkgname=nirmala-tests
pkgver=0.9
pkgrel=47
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r47.tar.gz"
sha256="3efb8119a7f8ec68ba9a402d22d9a9422b7304eca048d9f43b138ce53715a024"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
