pkgname=sbase-bin
pkgver=0.9
pkgrel=1
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r1.tar.gz"
sha256="c8bb05df2e3d11b368bd8d2a9fd8da2643549d960a47beaec58baf93631edb4b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
