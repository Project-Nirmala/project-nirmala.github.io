pkgname=sbase-bin
pkgver=0.9
pkgrel=44
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r44.tar.gz"
sha256="6be2086d18e544fac4d40e64f62c4980b511b1fff2fa09eb307fb08a27c4334c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
