pkgname=bsdtools-bin
pkgver=0.9
pkgrel=49
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r49.tar.gz"
sha256="905e15808c84ddde767f7ab8fb632317c361f601ef5c50b29a9f7b97b4de5e1b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
