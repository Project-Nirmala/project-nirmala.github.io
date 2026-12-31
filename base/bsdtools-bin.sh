pkgname=bsdtools-bin
pkgver=0.1
pkgrel=68
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r68.tar.gz"
sha256="cc95e10ccfbea5a5f6e9e74d1226d992fd206fb5345d0e9b5a0f14d7fc4af81a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
