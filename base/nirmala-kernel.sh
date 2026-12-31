pkgname=nirmala-kernel
pkgver=0.1
pkgrel=69
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r69.tar.gz"
sha256="6434cf2c8de278c70185831e8b059d3d347fc5fa40f9cf23ce8334f722763cb4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
