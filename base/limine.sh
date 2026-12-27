pkgname=limine
pkgver=0.9
pkgrel=56
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r56.tar.gz"
sha256="9795e52003b01befb9b35002918e17acc109c9f462902aef15a1c17241045111"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
