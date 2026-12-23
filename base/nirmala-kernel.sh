pkgname=nirmala-kernel
pkgver=0.9
pkgrel=43
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r43.tar.gz"
sha256="d434ae763fb2773e27e6797516f84dd1f4abdd8e27b80283818d005f48f32a3b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
