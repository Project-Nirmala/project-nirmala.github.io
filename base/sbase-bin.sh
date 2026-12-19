pkgname=sbase-bin
pkgver=0.9
pkgrel=34
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r34.tar.gz"
sha256="b76ac03f6b36d63fe4c6a435450600971f2955dcce2a50b40c9fcb568521a670"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
