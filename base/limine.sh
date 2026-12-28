pkgname=limine
pkgver=0.1
pkgrel=62
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r62.tar.gz"
sha256="4e3726badd96f25edacaa6ce554c4b7d37d9f158534cfb64256134ae6a3315b3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
