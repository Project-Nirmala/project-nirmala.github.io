pkgname=bsdtools-bin
pkgver=0.1
pkgrel=70
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r70.tar.gz"
sha256="4ef32f5c721b5a8dee008b27cd0a15fcfb17790df33e6f3d36ae39f029897ec3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
