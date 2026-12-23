pkgname=limine
pkgver=0.9
pkgrel=43
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r43.tar.gz"
sha256="df18af787fb370ad68c2e5e579f20a4e93e9dab1e07eb24c58c6f22a26518dda"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
