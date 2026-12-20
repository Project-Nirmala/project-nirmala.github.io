pkgname=limine
pkgver=0.9
pkgrel=36
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r36.tar.gz"
sha256="c843e76cb68dba5ccb278a60b0238604ded4c61762782ab7d8a38ae918ab5a40"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
