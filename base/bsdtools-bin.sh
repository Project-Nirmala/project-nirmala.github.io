pkgname=bsdtools-bin
pkgver=0.9
pkgrel=51
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r51.tar.gz"
sha256="98db3a21b8d83437abdaa686f823e721b19b5da1cb98d5f1014e0debaaee58d6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
