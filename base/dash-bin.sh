pkgname=dash-bin
pkgver=0.1
pkgrel=63
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r63.tar.gz"
sha256="99aca7e681bd1ab69c2f9815776f75589b94e3699c268d2a3c8ba8282dd7f04c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
