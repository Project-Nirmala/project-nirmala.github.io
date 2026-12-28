pkgname=nirmala-kernel
pkgver=0.1
pkgrel=62
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r62.tar.gz"
sha256="15c36dcfe25490ce9a10b21ea686720ef809eb71e0ea7bd9810a0c1ecd40bec1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
