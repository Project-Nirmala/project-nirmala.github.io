pkgname=oksh-bin
pkgver=0.9
pkgrel=51
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r51.tar.gz"
sha256="ce7b32f21ac8ede40c2597a64effb15b30e9397cd8a51cd74dd73772e450064c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
