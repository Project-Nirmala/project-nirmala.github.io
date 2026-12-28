pkgname=bsdtools-bin
pkgver=0.1
pkgrel=62
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r62.tar.gz"
sha256="168faa952f3f75f2491c59839123fcfea30cf15bcb93799989addfab3529b96e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
