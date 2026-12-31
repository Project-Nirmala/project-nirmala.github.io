pkgname=oksh-bin
pkgver=0.1
pkgrel=68
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r68.tar.gz"
sha256="431a33ccb467f9fa2212eb71c4717ed3331c1e584e72ad2ee58e3cef27c3e9fc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
