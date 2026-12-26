pkgname=gzip-bin
pkgver=0.9
pkgrel=51
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r51.tar.gz"
sha256="71078ada9ca72dabf95af333be650359d3b118beab652bc1fda9471a3aad6bdf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
