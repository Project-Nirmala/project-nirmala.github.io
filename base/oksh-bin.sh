pkgname=oksh-bin
pkgver=0.9
pkgrel=44
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r44.tar.gz"
sha256="342c7d92fdd06de5b857840992e090556741b1e79fff26a375636587570d0c43"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
