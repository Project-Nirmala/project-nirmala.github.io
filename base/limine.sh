pkgname=limine
pkgver=0.9
pkgrel=44
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r44.tar.gz"
sha256="de7aa0fd70627fa97f39251bf4e05107f3e5841f706c95a871680acb92bb4d77"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
