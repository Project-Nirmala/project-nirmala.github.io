pkgname=dash-bin
pkgver=0.9
pkgrel=51
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r51.tar.gz"
sha256="0041b5ffb71c967d4b71a8be8ba6e796325753ce9d43e6ccbdbdcc3047fb87af"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
