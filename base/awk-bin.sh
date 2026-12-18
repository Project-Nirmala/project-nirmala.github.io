pkgname=awk-bin
pkgver=0.9
pkgrel=33
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r33.tar.gz"
sha256="bc29636916a55358261729b1d3a1ec3f135bfa01f3d54831d896acc8fe79886b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
