pkgname=awk-bin
pkgver=0.9
pkgrel=1
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r1.tar.gz"
sha256="aa2dccdf48bb2883f193a6f1a16f83aa116a9a8cd71c8a4ff16de553e616e9b4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
