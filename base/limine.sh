pkgname=limine
pkgver=0.1
pkgrel=63
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r63.tar.gz"
sha256="afc12e51e2aff1bae6378a8b98a80a94b82e489ffa6da6d105020406f3f33286"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
