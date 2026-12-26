pkgname=dash-bin
pkgver=0.9
pkgrel=51
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r51.tar.gz"
sha256="32608b2506fc54a1282d2d50ee16d409ec798d4816beb6a03854b417b5372a8a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
