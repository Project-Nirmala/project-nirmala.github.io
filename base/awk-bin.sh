pkgname=awk-bin
pkgver=0.1
pkgrel=71
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r71.tar.gz"
sha256="6733a862ba63ffa1f6b92bf8f6f117b1b8e7bf08d4904f84dc50e9550f5ead1b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
