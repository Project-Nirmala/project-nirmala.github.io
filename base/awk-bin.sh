pkgname=awk-bin
pkgver=0.1
pkgrel=62
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r62.tar.gz"
sha256="7dc2222a1a43b04b19a76cd2598103f27e0edae8c77a31d152f0bde8cfb3ce9e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
