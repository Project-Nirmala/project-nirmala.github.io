pkgname=awk-bin
pkgver=0.1
pkgrel=69
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r69.tar.gz"
sha256="68cf045d19d49926ac3ffaf7be9e5f8c3be51d52c5cc88b08f6df483816cce82"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
