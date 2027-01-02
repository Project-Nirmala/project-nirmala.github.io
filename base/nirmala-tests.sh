pkgname=nirmala-tests
pkgver=0.1
pkgrel=73
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r73.tar.gz"
sha256="791e19ecb0c378f5314923962372b73b78c1816085d1a5130657babdec3f039d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
