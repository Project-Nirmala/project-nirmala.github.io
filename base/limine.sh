pkgname=limine
pkgver=0.1
pkgrel=62
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r62.tar.gz"
sha256="de30e842ae946e6b9cc5b43c2e91445cad78ee3a5c20fcb7d76f677f181025af"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
