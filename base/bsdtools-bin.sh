pkgname=bsdtools-bin
pkgver=0.9
pkgrel=47
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r47.tar.gz"
sha256="3eac436c2924c1d42d6a187dabb935b63b156ee48f604714c32116b358160c8d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
