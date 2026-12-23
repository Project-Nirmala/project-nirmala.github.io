pkgname=bsdtools-bin
pkgver=0.9
pkgrel=44
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r44.tar.gz"
sha256="bb0f3979db54cd4f77a7e2d8b876b265ed4fe0e2f881821e749dd4045a5ceceb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
