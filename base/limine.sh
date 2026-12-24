pkgname=limine
pkgver=0.9
pkgrel=47
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r47.tar.gz"
sha256="340a87dcd1d74b31bbd4eb70ef97b81a349c6819ec99408760cb0ec1e6117549"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
