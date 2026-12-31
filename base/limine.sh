pkgname=limine
pkgver=0.1
pkgrel=67
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r67.tar.gz"
sha256="0d66d36c3ff2ac7a52adbc8959cc2d870424f42cefd465152658fd763375ad89"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
