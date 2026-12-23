pkgname=sbase-bin
pkgver=0.9
pkgrel=44
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r44.tar.gz"
sha256="ee1a7c88ca81c7c29e62ec7c3207ea38c7368a66cc5990624411fe87031539ee"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
