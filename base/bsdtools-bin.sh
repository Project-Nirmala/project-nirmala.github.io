pkgname=bsdtools-bin
pkgver=0.9
pkgrel=43
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r43.tar.gz"
sha256="827bf9e10d4fb069e0131f9d0b6464d4d1445909754cdb0f83cb713ba4b2cc5a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
