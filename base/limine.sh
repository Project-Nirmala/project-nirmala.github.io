pkgname=limine
pkgver=0.9
pkgrel=43
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r43.tar.gz"
sha256="dab56b2968e4970e0ae8f8c7d827b761233e0c8249f59280e79bf0f97b0f4d47"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
