pkgname=nirmala-kernel
pkgver=0.1
pkgrel=62
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r62.tar.gz"
sha256="112981b7ce1a6e0c51676595907e4d5d65927e759f5fd68621f59d4f8771f4c5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
