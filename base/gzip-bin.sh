pkgname=gzip-bin
pkgver=0.9
pkgrel=43
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r43.tar.gz"
sha256="26a6282ef54812659e506a79807516c6b536c55a613703547cd424a73258496f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
