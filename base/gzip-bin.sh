pkgname=gzip-bin
pkgver=0.1
pkgrel=62
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r62.tar.gz"
sha256="fe8addd0807b4ee44a8d35e4b6c267b7eb189f15029892dd89b6ba3bdb6c1d6c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
