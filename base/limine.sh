pkgname=limine
pkgver=0.9
pkgrel=33
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r33.tar.gz"
sha256="8e61f595896e625578ec6f8f79d9393c5796d555be2ad1162d3c454f49646ce4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
