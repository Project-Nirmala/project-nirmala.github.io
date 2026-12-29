pkgname=dash-bin
pkgver=0.1
pkgrel=62
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r62.tar.gz"
sha256="f5945bd8cb6750eac993deb4953ce6721915632f5ec49a015fb05b2ab6c01625"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
