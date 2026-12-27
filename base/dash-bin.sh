pkgname=dash-bin
pkgver=0.9
pkgrel=52
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r52.tar.gz"
sha256="c68477f38b555b9c9ede3b17101f08c339fa7282d2d3461ccc273fb98cc56536"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
