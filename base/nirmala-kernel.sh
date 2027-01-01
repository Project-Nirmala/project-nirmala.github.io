pkgname=nirmala-kernel
pkgver=0.1
pkgrel=72
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r72.tar.gz"
sha256="49793472dd165c7eccbbe4426f64cdee97220c11fbd396acc0e0290394e796f7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
