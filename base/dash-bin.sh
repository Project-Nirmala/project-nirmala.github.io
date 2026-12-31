pkgname=dash-bin
pkgver=0.1
pkgrel=68
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r68.tar.gz"
sha256="aa46f2c3df12740a36cd38bc8a0b3ed452e8e7ccb395bb967f46062a66d882ac"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
