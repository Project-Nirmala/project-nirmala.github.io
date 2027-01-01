pkgname=limine
pkgver=0.1
pkgrel=72
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r72.tar.gz"
sha256="eab42fdd82ec4a963fa4da4d90c816ed45911c16d58986c7d934f42a8deda495"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
