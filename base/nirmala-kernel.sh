pkgname=nirmala-kernel
pkgver=0.9
pkgrel=33
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r33.tar.gz"
sha256="fdfd2d89dd68587b47ecdd85deab0467fb3ecff64709bdfdfa6a39c89427020b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
