pkgname=limine
pkgver=0.1
pkgrel=73
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r73.tar.gz"
sha256="9811b44da60fcb25f0788fe9957eab47c92a25a911dc9fc049b5da5f65034a83"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
