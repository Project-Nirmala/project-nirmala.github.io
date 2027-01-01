pkgname=nirmala-tests
pkgver=0.1
pkgrel=73
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r73.tar.gz"
sha256="f5959dff75164cdfd17795eee3bec6902a7fc0f8ce5e6866db2d8dd3208509fa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
