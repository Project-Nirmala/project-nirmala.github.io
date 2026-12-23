pkgname=limine
pkgver=0.9
pkgrel=44
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r44.tar.gz"
sha256="7e33e82bd6e5b0e6bc3825c410fe5bda3e1147d77e465b108cf1ec6ae03e1075"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
