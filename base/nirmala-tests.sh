pkgname=nirmala-tests
pkgver=0.9
pkgrel=43
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r43.tar.gz"
sha256="01bf9e378050f669ed35b4f43474cab598e71c0d8bb0a0370fd7d7d25b7fc652"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
