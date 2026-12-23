pkgname=limine
pkgver=0.9
pkgrel=43
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r43.tar.gz"
sha256="235b99d2dab2793639795381fe4f87b389ecc10e4cfc0badebc8a01e23eb8fd2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
