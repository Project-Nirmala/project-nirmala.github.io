pkgname=limine
pkgver=0.9
pkgrel=51
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r51.tar.gz"
sha256="38d1e12c0436f99ae0ea8db6ea6edecc9fba37c39de30db1cd808723b68e6904"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
