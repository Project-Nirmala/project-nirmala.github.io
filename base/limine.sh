pkgname=limine
pkgver=0.9
pkgrel=34
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r34.tar.gz"
sha256="1cd30f3c111211bd16b7653b7ef6f0c4e3c0be875e248cd76e2ea7d2d17f9f89"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
