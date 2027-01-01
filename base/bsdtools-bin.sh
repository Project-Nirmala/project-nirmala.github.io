pkgname=bsdtools-bin
pkgver=0.1
pkgrel=72
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r72.tar.gz"
sha256="552660c7958535610b8724a36f8dcc5250199b68c507ef9523592c731655266d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
