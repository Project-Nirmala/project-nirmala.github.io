pkgname=bsdtools-bin
pkgver=0.9
pkgrel=47
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r47.tar.gz"
sha256="1606e103201d6ec06bff1979a3409cf48ac1fc465b740bd4f37c91db8c3b1651"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
