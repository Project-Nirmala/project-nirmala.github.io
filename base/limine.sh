pkgname=limine
pkgver=0.9
pkgrel=33
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r33.tar.gz"
sha256="765787c4a0c0c3d4b360563c605097b25d4bf7e89478a332044e770fe09aba91"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
