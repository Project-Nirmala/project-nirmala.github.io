pkgname=bsdtools-bin
pkgver=0.9
pkgrel=1
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r1.tar.gz"
sha256="c0b84936de8a00c4f3bd958a9274f232fdb07cde367a32ca8a94608b40072515"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
