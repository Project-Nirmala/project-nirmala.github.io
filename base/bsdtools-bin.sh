pkgname=bsdtools-bin
pkgver=0.1
pkgrel=71
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r71.tar.gz"
sha256="bd665e36663286d1de8f307eefb9c4d599a5f21e99c1f3a1aa312719a516dac1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
