pkgname=nirmala-kernel
pkgver=0.9
pkgrel=1
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r1.tar.gz"
sha256="b4e4a9766b3680ac096b105be345f87f8f0f4a3f2ed8500cd4419bbde47bad6c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
