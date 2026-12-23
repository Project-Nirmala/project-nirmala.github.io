pkgname=limine
pkgver=0.9
pkgrel=44
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r44.tar.gz"
sha256="2c4cbcbe3539cf4b77b9270d34cea9ebe2343ccf162c1c1fb432741584c8e63a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
