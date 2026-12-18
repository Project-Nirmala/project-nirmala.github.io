pkgname=sbase-bin
pkgver=0.9
pkgrel=33
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r33.tar.gz"
sha256="3a0afba6085404ea122f2235d6f710dec53d661ace6bb1628ff84f43aabd78ef"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
