pkgname=limine
pkgver=0.1
pkgrel=69
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r69.tar.gz"
sha256="fa654aaf4e517fb4f0338b8b8023e605fc85dc041e202f5e288ba62190b47942"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
