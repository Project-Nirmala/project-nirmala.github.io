pkgname=limine
pkgver=0.1
pkgrel=72
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r72.tar.gz"
sha256="d66991b268bab4fed442b15a3fbce8c8857880d10148cb82a3a15c463a3b051a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
