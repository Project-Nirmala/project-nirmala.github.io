pkgname=nirmala-kernel
pkgver=0.9
pkgrel=34
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r34.tar.gz"
sha256="574ce72de26a092592aacc1fb1df9408c7d2dcbbf88f21d0b9809c8b12b32e63"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
