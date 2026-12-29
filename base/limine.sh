pkgname=limine
pkgver=0.1
pkgrel=63
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r63.tar.gz"
sha256="36e0d86de7ec022ae23de7554cf30e92c0336f1b5d1fc96679b2a8ac198dd018"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
