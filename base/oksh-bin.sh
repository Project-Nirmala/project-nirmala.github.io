pkgname=oksh-bin
pkgver=0.1
pkgrel=63
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r63.tar.gz"
sha256="1a9eba9debaa33a9957180a518483560807733aed4fe3130b71c30589c5180fd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
