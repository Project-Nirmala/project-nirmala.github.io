pkgname=limine
pkgver=0.9
pkgrel=36
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r36.tar.gz"
sha256="74d6c98b9ce464956a760efd89d9ab4566b9c0cc9fb7d9fc8f422d131bc8c634"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
