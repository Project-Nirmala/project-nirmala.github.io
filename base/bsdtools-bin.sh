pkgname=bsdtools-bin
pkgver=0.1
pkgrel=66
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r66.tar.gz"
sha256="4c2cb1a7ec008d555c7d5b530b522bcbdf21e29596402878fd10ed4b4a8eacee"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
