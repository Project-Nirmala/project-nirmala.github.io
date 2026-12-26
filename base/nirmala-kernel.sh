pkgname=nirmala-kernel
pkgver=0.9
pkgrel=51
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r51.tar.gz"
sha256="87817853ddd7cc6dcf96088b0aa1693da677f98107a8d55990a570a296125baf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
