pkgname=nirmala-kernel
pkgver=0.9
pkgrel=51
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r51.tar.gz"
sha256="a5484368c90c8787f452c2f23c66601befe29c9958974567e158bf2dd12cc1d7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
