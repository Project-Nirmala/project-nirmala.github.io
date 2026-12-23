pkgname=sbase-bin
pkgver=0.9
pkgrel=43
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r43.tar.gz"
sha256="3acd446ea5005e18c8ee7083909ddee6cd3762ded4353a2c0884c30dcbd93c66"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
