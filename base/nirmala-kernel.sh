pkgname=nirmala-kernel
pkgver=0.1
pkgrel=73
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r73.tar.gz"
sha256="2cfad7e2e9dd123cd1bc60904a4f3de35301b2e3ae976c07461fe72826f2f75f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
