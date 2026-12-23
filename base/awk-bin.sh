pkgname=awk-bin
pkgver=0.9
pkgrel=44
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r44.tar.gz"
sha256="2a49528731e64d13d028db47cb1ebc99eefd6707b9e7c3aab4ed3f33855d176f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
