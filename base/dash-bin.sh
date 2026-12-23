pkgname=dash-bin
pkgver=0.9
pkgrel=43
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r43.tar.gz"
sha256="d33f6ffe0c11a8bafa1a3e8088746f4bf9d2a2808cd505aa11ed7efbdbd4f023"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
