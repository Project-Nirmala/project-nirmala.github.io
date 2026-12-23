pkgname=nirmala-kernel
pkgver=0.9
pkgrel=44
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r44.tar.gz"
sha256="e0fe20f98dc1484563bd6650f8fbfb1389c29cf6e79c1052f9e3423020a5593b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
