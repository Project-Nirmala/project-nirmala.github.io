pkgname=nirmala-kernel
pkgver=0.9
pkgrel=43
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r43.tar.gz"
sha256="9a5bf8e83d92640b5b375cf71c7991434e3803aaac249c9cc1b55ffd9a52e2b2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
