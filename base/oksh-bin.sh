pkgname=oksh-bin
pkgver=0.9
pkgrel=51
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r51.tar.gz"
sha256="1af8126726f20929e3d217cad8377c536e6328b6ce6a3a3bdc7b66927c6cc3cb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
