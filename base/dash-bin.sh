pkgname=dash-bin
pkgver=0.1
pkgrel=62
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r62.tar.gz"
sha256="5f4dc50c97fec171d7eed49dc13aa41e4909b8643b29a431cf016a064acca6f9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
