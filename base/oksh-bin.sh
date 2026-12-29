pkgname=oksh-bin
pkgver=0.1
pkgrel=62
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r62.tar.gz"
sha256="3f7d26703c33c6c229bc0375546c230473bbac52396dbf9925b1441442dbecef"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
