pkgname=bsdtools-bin
pkgver=0.1
pkgrel=72
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r72.tar.gz"
sha256="b09a1024beeddd834a2c920ee7959dd27b23b1b1d3d85a8838d9362c38dd1965"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
