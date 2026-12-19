pkgname=dash-bin
pkgver=0.9
pkgrel=35
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r35.tar.gz"
sha256="f27f2456ec1745371395a3abb1c750ef7e19bdf457c119f86c118f02b10a927e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
