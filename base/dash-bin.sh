pkgname=dash-bin
pkgver=0.1
pkgrel=63
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r63.tar.gz"
sha256="b7b21e9c7c28e1828c0e8d2d1185b8c8ba7c7c35bbd0f84c333ba050fea78754"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
