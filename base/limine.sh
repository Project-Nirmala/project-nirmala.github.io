pkgname=limine
pkgver=0.9
pkgrel=49
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r49.tar.gz"
sha256="e455c30429294a7283aa213058fb3df340d7814591c6c15c036b323b1a8a4469"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
