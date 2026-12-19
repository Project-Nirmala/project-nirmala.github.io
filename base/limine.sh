pkgname=limine
pkgver=0.9
pkgrel=34
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r34.tar.gz"
sha256="4cde63ba5993ac51ce302eee48fa2f39fa04b7e7964f486ae86dd23a79c1deaa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
