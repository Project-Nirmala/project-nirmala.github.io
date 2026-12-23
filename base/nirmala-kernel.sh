pkgname=nirmala-kernel
pkgver=0.9
pkgrel=44
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r44.tar.gz"
sha256="3125a12a36cee0d28cb76406a60a1710590554ad1f1dad89cde8e0eb7f22524d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
