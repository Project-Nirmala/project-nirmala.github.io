pkgname=bsdtools-bin
pkgver=0.1
pkgrel=64
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r64.tar.gz"
sha256="d1563de8568e7fb042ad497bb61f324a75454ffb657f10f01a5da339e7d3ae41"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
