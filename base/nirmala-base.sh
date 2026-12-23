pkgname=nirmala-base
pkgver=0.9
pkgrel=44
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r44.tar.gz"
sha256="0e4c4d5af57033473dd6ecb819643f739ef8f0b336e0212a7fea0858fbb49ee2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
