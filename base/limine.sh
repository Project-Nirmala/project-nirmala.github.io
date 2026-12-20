pkgname=limine
pkgver=0.9
pkgrel=36
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r36.tar.gz"
sha256="dfca12a05e794ab691283e697839f058960f23e0d7ab4226b29c4a5689a0f791"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
