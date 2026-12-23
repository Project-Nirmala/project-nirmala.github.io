pkgname=nirmala-kernel
pkgver=0.9
pkgrel=44
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r44.tar.gz"
sha256="8ba81781195257fb3cdb8e4ed252bceb0e18e970352adb73616da476a6f9e3f0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
