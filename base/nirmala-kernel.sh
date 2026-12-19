pkgname=nirmala-kernel
pkgver=0.9
pkgrel=35
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r35.tar.gz"
sha256="e0db10d8299b2fed7d5c722b26063e27fbdef1a224b8390f4a1560d1f7aa58be"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
