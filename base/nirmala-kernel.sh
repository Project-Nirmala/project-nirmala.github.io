pkgname=nirmala-kernel
pkgver=0.1
pkgrel=71
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r71.tar.gz"
sha256="a21055b19a878bd8d5883140f023f0cdd883aa6268c2ebe6c0943026a6abb130"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
