pkgname=nirmala-kernel
pkgver=0.9
pkgrel=35
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r35.tar.gz"
sha256="c18be60706712abf90ab0e13c0f41a1c9b405566f35177c416010900993271a5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
