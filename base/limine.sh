pkgname=limine
pkgver=0.1
pkgrel=64
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r64.tar.gz"
sha256="924648de6f78e20232f886c7746bad369efd565046ba3d6ba3372c456c792919"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
