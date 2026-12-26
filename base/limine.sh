pkgname=limine
pkgver=0.9
pkgrel=49
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r49.tar.gz"
sha256="e9a98260e8283d9287d30af31107863dc78fd20a5fe10a6f276d046e3766ed53"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
