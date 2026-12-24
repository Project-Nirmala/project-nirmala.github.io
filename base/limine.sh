pkgname=limine
pkgver=0.9
pkgrel=1
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r1.tar.gz"
sha256="b224e3a5460d0e864029215a970e4d6b73c4f4b91b3ccb90e4b4d355210baf1b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
