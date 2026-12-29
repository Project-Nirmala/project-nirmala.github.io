pkgname=oksh-bin
pkgver=0.1
pkgrel=64
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r64.tar.gz"
sha256="2af1239d0e86160d62dccdc4eef7ff9a5d00abf8699d7786f97568b66741f10f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
