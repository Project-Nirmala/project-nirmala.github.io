pkgname=nirmala-tests
pkgver=0.1
pkgrel=72
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r72.tar.gz"
sha256="1fd2580f9b3045a1b71f5b4adeeb9737a1e5e183c0e1eaa5f7acca709e8a1733"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
