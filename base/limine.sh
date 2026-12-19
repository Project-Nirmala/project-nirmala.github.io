pkgname=limine
pkgver=0.9
pkgrel=35
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r35.tar.gz"
sha256="9ee52df0ab7978b2fb599f60a7491a89daef8d97415869f578fa9c4c4ef152aa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
