pkgname=oksh-bin
pkgver=0.9
pkgrel=47
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r47.tar.gz"
sha256="0857c48ce48832de78c765c474347f95cf70260a25b182577295250c184ac777"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
