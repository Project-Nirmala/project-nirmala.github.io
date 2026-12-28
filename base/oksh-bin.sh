pkgname=oksh-bin
pkgver=0.1
pkgrel=62
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r62.tar.gz"
sha256="6037c64bfb294d992871860ebdd74acc4a686d434d8e4c74849ad9fe7fb5f57b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
