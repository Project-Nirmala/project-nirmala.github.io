pkgname=limine
pkgver=0.9
pkgrel=49
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r49.tar.gz"
sha256="12ae2b7de1fb432361c793c53806205d2e99ae29c7ad26be862a13dd2de0fbd3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
