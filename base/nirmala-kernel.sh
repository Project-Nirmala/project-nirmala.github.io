pkgname=nirmala-kernel
pkgver=0.9
pkgrel=36
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r36.tar.gz"
sha256="45dc46d84867bcb7cf5a5d98ced91d388f284e1be5b1a0a838bbc79c0b12af76"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
