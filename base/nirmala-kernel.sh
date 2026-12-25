pkgname=nirmala-kernel
pkgver=0.9
pkgrel=47
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r47.tar.gz"
sha256="41faef4b360401a3244703f34289883f142e73464f51822041a81909bd7ce110"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
